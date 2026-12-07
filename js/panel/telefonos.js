(() => {
  const $ = id => document.getElementById(id);
  const api = window.GokuAPI;
  const form = $("phoneForm");
  const modal = $("phoneModal");
  const detailModal = $("detailModal");
  let phones = [];
  let newPhoto = "";
  let currentPhoto = "";
  let removePhoto = false;
  const REPARACIONES = [
    "Cambio de pantalla",
    "Cambio de batería",
    "Cambio de entrada de carga",
    "Cambio de módulo de carga",
    "Cambio de botón de encendido",
    "Reparación de software",
    "Cambio de cámara",
  ];
  const OTRA = "__otra";
  const catalogo = {};
  const OTRO = "__otro";

  function todayISO() {
    const d = new Date();
    return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, "0")}-${String(d.getDate()).padStart(2, "0")}`;
  }
  function escapeHTML(value = "") {
    return String(value).replace(
      /[&<>"']/g,
      c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" })[c],
    );
  }
  function formatDate(value) {
    if (!value) return "—";
    const parts = value.split("-");
    return parts.length === 3 ? `${parts[2]}/${parts[1]}/${parts[0]}` : value;
  }
  function statusClass(status) {
    return (
      {
        Recibido: "received",
        "En revisión": "review",
        "En reparación": "repair",
        "Listo para entregar": "ready",
        Entregado: "delivered",
      }[status] || "received"
    );
  }

  async function load() {
    try {
      phones = await api.pedir("telefonos/index.php");
    } catch (e) {
      api.avisar(e.message, "error");
      phones = [];
    }
    render();
  }

  function updateStats() {
    $("totalCount").textContent = phones.length;
    $("reviewCount").textContent = phones.filter(p => p.status === "En revisión").length;
    $("repairCount").textContent = phones.filter(p => p.status === "En reparación").length;
    $("readyCount").textContent = phones.filter(p => p.status === "Listo para entregar").length;
  }
  function imagenEquipo(p) {
    const src = p.modelImage || p.photo;
    if (!src) return `<span class="device-placeholder">▣</span>`;
    return `<img src="${escapeHTML(api.foto(src))}" alt="${escapeHTML(p.brand + " " + p.model)}" data-ampliar>`;
  }
  function filaTelefono(p) {
    return `
      <tr>
        <td>
          <div class="phone-device-cell">
            ${imagenEquipo(p)}
            <span>
              <strong>${escapeHTML(p.brand)} ${escapeHTML(p.model)}</strong>
              <small>${escapeHTML(p.repair || "Reparación por definir")}</small>
              <small class="ticket-code-inline">Código: ${escapeHTML(p.ticketCode || "Pendiente")}</small>
            </span>
          </div>
        </td>
        <td><strong class="table-primary">${escapeHTML(p.customer)}</strong></td>
        <td>${formatDate(p.received)}</td>
        <td><span class="phone-status ${statusClass(p.status)}">${escapeHTML(p.status)}</span></td>
        <td>${escapeHTML(p.contact)}</td>
        <td>
          <div class="phone-row-actions">
            <button type="button" data-action="detail" data-id="${p.id}">Ver</button>
            <button type="button" data-action="edit" data-id="${p.id}">Editar</button>
            <button type="button" class="delete-action" data-action="delete" data-id="${p.id}">×</button>
          </div>
        </td>
      </tr>`;
  }
  function render() {
    updateStats();
    const term = $("phoneSearch").value.trim().toLowerCase(),
      status = $("statusFilter").value;
    const filtered = phones.filter(
      p =>
        [p.customer, p.contact, p.brand, p.model, p.repair, p.diagnosis, p.ticketCode]
          .join(" ")
          .toLowerCase()
          .includes(term) &&
        (!status || p.status === status),
    );
    $("phoneTableBody").innerHTML = filtered.map(filaTelefono).join("");
    $("phoneEmpty").hidden = filtered.length > 0;
    $("phoneTableBody").closest("table").hidden = filtered.length === 0;
    if (phones.length && !filtered.length) {
      $("phoneEmpty").querySelector("strong").textContent = "No se encontraron resultados";
      $("phoneEmpty").querySelector("small").textContent =
        "Probá con otro término o cambiá el filtro de estado.";
      $("emptyAddBtn").hidden = true;
    } else {
      $("phoneEmpty").querySelector("strong").textContent = "No hay teléfonos registrados";
      $("phoneEmpty").querySelector("small").textContent =
        "Cuando agregués un equipo, aparecerá en esta lista.";
      $("emptyAddBtn").hidden = false;
    }
  }
  async function modelosDe(marca) {
    if (!marca || marca === "Otra") return [];
    if (!catalogo[marca]) {
      try {
        catalogo[marca] = await api.pedir(`modelos/index.php?marca=${encodeURIComponent(marca)}`);
      } catch (e) {
        api.avisar(e.message, "error");
        return [];
      }
    }
    return catalogo[marca];
  }
  function modeloEscrito() {
    const sel = $("phoneModelSelect");
    return sel.hidden || sel.value === OTRO ? $("phoneModel").value.trim() : sel.value;
  }
  function mostrarModelo() {
    const marca = $("phoneBrand").value,
      nombre = modeloEscrito(),
      box = $("modelBox");
    if (!marca || marca === "Otra" || !nombre) {
      box.hidden = true;
      return;
    }
    const m = (catalogo[marca] || []).find(x => x.model === nombre);
    const img = m && m.image;
    box.hidden = false;
    $("modelName").textContent = `${marca} ${nombre}`;
    $("modelImage").alt = `${marca} ${nombre}`;
    $("modelImage").hidden = !img;
    $("modelEmpty").hidden = !!img;
    if (img) $("modelImage").src = api.foto(img);
    $("modelImageBtn").textContent = img ? "Cambiar imagen del modelo" : "Agregar imagen del modelo";
  }
  async function llenarModelos(marca, elegido = "") {
    const sel = $("phoneModelSelect"),
      txt = $("phoneModel");
    if (!marca) {
      sel.hidden = false;
      sel.disabled = true;
      sel.required = true;
      sel.innerHTML = '<option value="">Elegí primero la marca</option>';
      txt.hidden = true;
      txt.required = false;
      txt.value = "";
      mostrarModelo();
      return;
    }
    if (marca === "Otra") {
      sel.hidden = true;
      sel.required = false;
      txt.hidden = false;
      txt.required = true;
      txt.value = elegido;
      mostrarModelo();
      return;
    }
    const lista = await modelosDe(marca);
    if ($("phoneBrand").value !== marca) return;
    const opciones = lista.map(m => `<option value="${escapeHTML(m.model)}">${escapeHTML(m.model)}</option>`);
    sel.innerHTML = [
      `<option value="">Seleccionar modelo</option>`,
      ...opciones,
      `<option value="${OTRO}">Otro modelo (escribir)…</option>`,
    ].join("");
    sel.hidden = false;
    sel.disabled = false;
    sel.required = true;
    const enLista = lista.some(m => m.model === elegido);
    sel.value = elegido ? (enLista ? elegido : OTRO) : "";
    txt.hidden = sel.value !== OTRO;
    txt.required = !txt.hidden;
    txt.value = enLista ? "" : elegido;
    mostrarModelo();
  }
  function showPreview(src) {
    $("photoPreview").src = src || "";
    $("photoPreview").hidden = !src;
    $("photoEmpty").hidden = !!src;
    $("photoBtn").textContent = src ? "Cambiar foto" : "Agregar foto";
    $("photoRemove").hidden = !src;
  }
  function llenarReparaciones(actual = "") {
    const escrita = actual && !REPARACIONES.includes(actual);
    $("phoneRepair").innerHTML = [
      `<option value="">Sin definir</option>`,
      ...REPARACIONES.map(r => `<option>${escapeHTML(r)}</option>`),
      `<option value="${OTRA}">Otra reparación (escribir)…</option>`,
    ].join("");
    $("phoneRepair").value = escrita ? OTRA : actual;
    $("phoneRepairOther").hidden = !escrita;
    $("phoneRepairOther").value = escrita ? actual : "";
  }
  function reparacionElegida() {
    return $("phoneRepair").value === OTRA ? $("phoneRepairOther").value.trim() : $("phoneRepair").value;
  }
  function openModal(phone = null) {
    form.reset();
    newPhoto = "";
    currentPhoto = "";
    removePhoto = false;
    $("phoneId").value = "";
    showPreview("");
    llenarReparaciones("");
    $("modalTitle").textContent = phone ? "Editar teléfono" : "Registrar teléfono";
    form.querySelector('[type="submit"]').textContent = phone ? "Guardar cambios" : "Guardar registro";
    $("receivedDate").value = todayISO();
    llenarModelos("");
    if (phone) {
      $("phoneId").value = phone.id;
      $("customerName").value = phone.customer;
      $("customerPhone").value = phone.contact;
      if (![...$("phoneBrand").options].some(o => o.value === phone.brand))
        $("phoneBrand").add(new Option(phone.brand));
      $("phoneBrand").value = phone.brand;
      llenarModelos(phone.brand, phone.model);
      $("receivedDate").value = phone.received;
      $("phoneStatus").value = phone.status;
      llenarReparaciones(phone.repair || "");
      $("phoneDiagnosis").value = phone.diagnosis || "";
      currentPhoto = phone.photo || "";
      showPreview(api.foto(currentPhoto));
    }
    modal.classList.add("open");
    modal.setAttribute("aria-hidden", "false");
    document.body.classList.add("modal-open");
    $("customerName").focus();
  }
  function closeModal(target = modal) {
    target.classList.remove("open");
    target.setAttribute("aria-hidden", "true");
    if (!document.querySelector(".phone-modal-backdrop.open")) document.body.classList.remove("modal-open");
  }
  function showDetail(phone) {
    $("detailTitle").textContent = `${phone.brand} ${phone.model}`;
    const fotoCliente =
      phone.photo && phone.modelImage
        ? `
        <div class="detail-full">
          <small>Foto del teléfono del cliente</small>
          <img class="detail-photo" src="${escapeHTML(api.foto(phone.photo))}" alt="Foto del teléfono de ${escapeHTML(phone.customer)}" data-ampliar>
        </div>`
        : "";
    const garantia = phone.warrantyId
      ? `
        <div class="detail-full warranty-inline">
          <small>Garantía asociada</small>
          <p>Vence el ${formatDate(phone.warrantyEnd)} · <a href="garantias.html">Ver garantía</a></p>
        </div>`
      : "";
    $("phoneDetailContent").innerHTML = `
      <div class="detail-top">
        ${phone.modelImage || phone.photo ? imagenEquipo(phone) : `<div class="detail-placeholder">▣</div>`}
        <div>
          <span class="phone-status ${statusClass(phone.status)}">${escapeHTML(phone.status)}</span>
          <h3>${escapeHTML(phone.customer)}</h3>
          <p>${escapeHTML(phone.contact)}</p>
        </div>
      </div>
      <div class="detail-grid">
        <div class="ticket-code-detail">
          <small>CÓDIGO DE CONSULTA PARA EL CLIENTE</small>
          <strong>${escapeHTML(phone.ticketCode || "Código pendiente")}</strong>
          <button type="button" class="ticket-copy-btn" id="copyTicketCodeBtn">Copiar código</button>
        </div>
        <div><small>Marca y modelo</small><strong>${escapeHTML(phone.brand)} ${escapeHTML(phone.model)}</strong></div>
        <div><small>Fecha de ingreso</small><strong>${formatDate(phone.received)}</strong></div>
        <div class="detail-full"><small>Reparación</small><p>${escapeHTML(phone.repair || "Por definir")}</p></div>
        <div class="detail-full"><small>Diagnóstico / notas</small><p>${escapeHTML(phone.diagnosis || "Sin notas.")}</p></div>
        ${fotoCliente}
        ${garantia}
      </div>
      <div class="phone-form-actions">
        <button class="phone-secondary-btn" type="button" id="detailCloseAction">Cerrar</button>
        <button class="admin-primary-btn" type="button" id="detailEditAction">Editar registro</button>
      </div>`;
    detailModal.classList.add("open");
    detailModal.setAttribute("aria-hidden", "false");
    document.body.classList.add("modal-open");
    $("detailCloseAction").onclick = () => closeModal(detailModal);
    $("detailEditAction").onclick = () => {
      closeModal(detailModal);
      openModal(phone);
    };
    $("copyTicketCodeBtn").onclick = async () => {
      const code = phone.ticketCode || "";
      try {
        await navigator.clipboard.writeText(code);
        api.avisar("Código copiado.", "success");
      } catch {
        window.prompt("Copiá el código de consulta:", code);
      }
    };
  }
  $("newPhoneBtn").onclick = () => openModal();
  $("emptyAddBtn").onclick = () => openModal();
  $("closeModalBtn").onclick = () => closeModal();
  $("cancelModalBtn").onclick = () => closeModal();
  $("closeDetailBtn").onclick = () => closeModal(detailModal);
  modal.addEventListener("click", e => {
    if (e.target === modal) closeModal();
  });
  detailModal.addEventListener("click", e => {
    if (e.target === detailModal) closeModal(detailModal);
  });
  $("phoneSearch").oninput = render;
  $("statusFilter").onchange = render;
  $("photoBtn").onclick = () => $("phonePhoto").click();
  $("photoRemove").onclick = () => {
    newPhoto = "";
    removePhoto = !!currentPhoto;
    $("phonePhoto").value = "";
    showPreview("");
  };
  $("phonePhoto").onchange = async e => {
    const file = e.target.files[0];
    e.target.value = "";
    if (!file) return;
    if (file.size > 40000000) {
      alert("La fotografía debe pesar menos de 40 MB.");
      return;
    }
    try {
      newPhoto = await api.leerFoto(file, 1000);
      removePhoto = false;
      showPreview(newPhoto);
    } catch (err) {
      alert(err.message);
    }
  };
  $("phoneRepair").onchange = () => {
    const otra = $("phoneRepair").value === OTRA;
    $("phoneRepairOther").hidden = !otra;
    $("phoneRepairOther").required = otra;
    if (otra) $("phoneRepairOther").focus();
    else $("phoneRepairOther").value = "";
  };
  $("phoneBrand").onchange = () => llenarModelos($("phoneBrand").value);
  $("phoneModelSelect").onchange = () => {
    const otro = $("phoneModelSelect").value === OTRO;
    $("phoneModel").hidden = !otro;
    $("phoneModel").required = otro;
    if (otro) $("phoneModel").focus();
    mostrarModelo();
  };
  $("phoneModel").oninput = mostrarModelo;
  $("modelImageBtn").onclick = () => $("modelImageInput").click();
  $("modelImageInput").onchange = async e => {
    const file = e.target.files[0];
    e.target.value = "";
    if (!file) return;
    const marca = $("phoneBrand").value,
      nombre = modeloEscrito();
    try {
      const imagen = await api.leerFoto(file, 800);
      const m = await api.pedir("modelos/index.php", {
        method: "POST",
        cuerpo: { brand: marca, model: nombre, image: imagen },
      });
      const lista = catalogo[marca] || (catalogo[marca] = []);
      const i = lista.findIndex(x => x.model === m.model);
      if (i >= 0) {
        lista[i] = m;
        mostrarModelo();
      } else {
        lista.push(m);
        await llenarModelos(marca, m.model);
      }
      api.avisar("Imagen del modelo guardada.", "success");
    } catch (err) {
      alert(err.message);
    }
  };
  form.onsubmit = async e => {
    e.preventDefault();
    const id = $("phoneId").value,
      button = form.querySelector('[type="submit"]');
    const previous = phones.find(p => String(p.id) === id);
    const body = {
      customer: $("customerName").value.trim(),
      contact: $("customerPhone").value.trim(),
      brand: $("phoneBrand").value,
      model: modeloEscrito(),
      received: $("receivedDate").value,
      status: $("phoneStatus").value,
      repair: reparacionElegida(),
      diagnosis: $("phoneDiagnosis").value.trim(),
      photo: newPhoto || null,
      removePhoto,
    };
    button.disabled = true;
    try {
      const saved = await api.pedir(
        id ? `telefonos/index.php?id=${encodeURIComponent(id)}` : "telefonos/index.php",
        { method: id ? "PUT" : "POST", cuerpo: body },
      );
      closeModal();
      await load();
      if (id) {
        api.avisar("Registro del teléfono actualizado.", "success");
      } else {
        showDetail(saved);
        api.avisar("Teléfono registrado. Entregá al cliente el código que aparece en la ficha.", "success");
      }
      if (saved.status === "Entregado" && !previous?.warrantyId)
        api.avisar("La garantía de un mes se agregó automáticamente.", "info");
    } catch (err) {
      alert(err.message);
    } finally {
      button.disabled = false;
    }
  };
  $("phoneTableBody").onclick = async e => {
    const b = e.target.closest("button[data-action]");
    if (!b) return;
    const p = phones.find(x => String(x.id) === b.dataset.id);
    if (!p) return;
    if (b.dataset.action === "detail") showDetail(p);
    if (b.dataset.action === "edit") openModal(p);
    if (b.dataset.action === "delete" && confirm(`¿Querés eliminar el registro de ${p.brand} ${p.model}?`)) {
      try {
        await api.pedir(`telefonos/index.php?id=${p.id}`, { method: "DELETE" });
        await load();
        api.avisar("Registro eliminado.", "info");
      } catch (err) {
        alert(err.message);
      }
    }
  };
  document.addEventListener("keydown", e => {
    if (e.key === "Escape") {
      closeModal(modal);
      closeModal(detailModal);
    }
  });
  load();
})();
