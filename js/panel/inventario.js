(() => {
  const $ = id => document.getElementById(id),
    api = window.GokuAPI;
  let rows = [];
  let newPhoto = "",
    currentPhoto = "";
  const money = n => "₡" + Number(n || 0).toLocaleString("es-CR", { maximumFractionDigits: 2 });
  const esc = s =>
    String(s ?? "").replace(
      /[&<>"']/g,
      c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c],
    );
  const isNull = v => v === null || v === undefined || v === "";
  async function load() {
    try {
      rows = await api.pedir("productos/index.php");
    } catch (e) {
      api.avisar(e.message, "error");
      rows = [];
    }
    render();
  }
  function filaProducto(x) {
    const foto = x.photo
      ? `<img src="${esc(api.foto(x.photo))}" alt="${esc(x.name)}" data-ampliar>`
      : `<span class="device-placeholder">▤</span>`;
    const precio = isNull(x.price)
      ? `<span class="phone-status review">Sin precio</span>`
      : `<strong class="table-primary">${money(x.price)}</strong>`;
    return `
      <tr>
        <td>
          <div class="phone-device-cell">
            ${foto}
            <span><strong>${esc(x.name)}</strong><small>${esc(x.brand || "Sin marca")}</small></span>
          </div>
        </td>
        <td>${esc(x.code || "—")}</td>
        <td>${esc(x.category)}</td>
        <td>${precio}</td>
        <td>
          <div class="phone-row-actions">
            <button data-edit="${x.id}">Editar</button>
            <button class="delete-action" data-del="${x.id}">×</button>
          </div>
        </td>
      </tr>`;
  }
  function render() {
    const term = $("invSearch").value.toLowerCase(),
      cat = $("invCategory").value,
      filtered = rows.filter(
        x =>
          (!term || [x.name, x.code, x.brand].join(" ").toLowerCase().includes(term)) &&
          (!cat || x.category === cat),
      );
    const priced = rows.filter(x => !isNull(x.price)).length;
    const totals = {
      invTotal: rows.length,
      invPriced: priced,
      invNoPrice: rows.length - priced,
      invCats: new Set(rows.map(x => x.category)).size,
    };
    Object.entries(totals).forEach(([id, value]) =>
      window.GokuUI?.count ? window.GokuUI.count($(id), value) : ($(id).textContent = value),
    );
    $("invRows").innerHTML = filtered.map(filaProducto).join("");
    $("invEmpty").hidden = filtered.length > 0;
    $("invTable").hidden = !filtered.length;
    $("invEmpty").querySelector("strong").textContent =
      rows.length && !filtered.length ? "No se encontraron productos" : "No hay productos registrados";
    $("invEmpty").querySelector("small").textContent =
      rows.length && !filtered.length
        ? "Probá con otro término o categoría."
        : "Agregá el primer producto al inventario.";
    $("invEmptyAdd").hidden = rows.length > 0 && !filtered.length;
  }
  function close() {
    $("invModal").classList.remove("open");
    $("invModal").setAttribute("aria-hidden", "true");
    document.body.classList.remove("modal-open");
  }
  function open(x) {
    $("invForm").reset();
    newPhoto = "";
    currentPhoto = x?.photo || "";
    $("invId").value = x?.id || "";
    $("invModalTitle").textContent = x ? "Editar producto" : "Agregar producto";
    $("invName").value = x?.name || "";
    $("invCode").value = x?.code || "";
    $("invCat").value = x?.category || "";
    $("invBrand").value = x?.brand || "";
    $("invPrice").value = x?.price ?? "";
    const src = api.foto(currentPhoto);
    $("invPhotoPreview").src = src;
    $("invPhotoPreview").hidden = !src;
    $("invModal").classList.add("open");
    $("invModal").setAttribute("aria-hidden", "false");
    document.body.classList.add("modal-open");
  }
  $("invAdd").onclick = () => open();
  $("invEmptyAdd").onclick = () => open();
  $("invClose").onclick = close;
  $("invCancel").onclick = close;
  $("invSearch").oninput = render;
  $("invCategory").onchange = render;
  $("invPhoto").onchange = async e => {
    const file = e.target.files[0];
    if (!file) return;
    if (file.size > 40000000) {
      alert("La fotografía debe pesar menos de 40 MB.");
      e.target.value = "";
      return;
    }
    try {
      newPhoto = await api.leerFoto(file, 1000);
      $("invPhotoPreview").src = newPhoto;
      $("invPhotoPreview").hidden = false;
    } catch (err) {
      alert(err.message);
      e.target.value = "";
    }
  };
  $("invForm").onsubmit = async e => {
    e.preventDefault();
    const id = $("invId").value,
      previous = rows.find(a => String(a.id) === id),
      button = $("invForm").querySelector('[type="submit"]');
    const body = {
      name: $("invName").value.trim(),
      code: $("invCode").value.trim(),
      category: $("invCat").value,
      brand: $("invBrand").value.trim(),
      price: $("invPrice").value,
      photo: newPhoto || null,
      featured: !!previous?.featured,
    };
    button.disabled = true;
    try {
      await api.pedir(id ? `productos/index.php?id=${encodeURIComponent(id)}` : "productos/index.php", {
        method: id ? "PUT" : "POST",
        cuerpo: body,
      });
      close();
      await load();
      api.avisar(id ? "Producto actualizado correctamente." : "Producto agregado al inventario.", "success");
    } catch (err) {
      alert(err.message);
    } finally {
      button.disabled = false;
    }
  };
  $("invRows").onclick = async e => {
    const ed = e.target.closest("[data-edit]"),
      del = e.target.closest("[data-del]");
    if (ed) open(rows.find(x => String(x.id) === ed.dataset.edit));
    if (del) {
      const x = rows.find(x => String(x.id) === del.dataset.del);
      if (x && confirm(`¿Eliminar ${x.name} del inventario?`)) {
        try {
          await api.pedir(`productos/index.php?id=${x.id}`, { method: "DELETE" });
          await load();
          api.avisar("Producto eliminado del inventario.", "info");
        } catch (err) {
          alert(err.message);
        }
      }
    }
  };
  $("invModal").onclick = e => {
    if (e.target === $("invModal")) close();
  };
  document.addEventListener("keydown", e => {
    if (e.key === "Escape") close();
  });
  load();
})();
