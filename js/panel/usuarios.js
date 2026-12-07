(() => {
  const $ = id => document.getElementById(id);
  const api = window.GokuAPI;
  const esc = s => String(s ?? "").replace(/[&<>"']/g, c => ({ "&": "&amp;", "<": "&lt;", ">": "&gt;", '"': "&quot;", "'": "&#39;" }[c]));
  let usuarios = [];
  let modo = "nuevo";

  async function cargar() {
    try { usuarios = await api.pedir("backend/usuarios.php"); }
    catch (e) { api.avisar(e.message, "error"); usuarios = []; }
    pintar();
  }

  function pintar() {
    const soloUno = usuarios.length <= 1;
    $("userTotal").textContent = usuarios.length;
    $("userList").innerHTML = usuarios.map(u => `
      <article class="user-row">
        <span class="user-row-avatar">${esc((u.nombre || u.usuario).charAt(0).toUpperCase())}</span>
        <span class="user-row-info"><strong>${esc(u.nombre)}${u.yo ? ' <em class="user-you">Vos</em>' : ""}</strong><small>@${esc(u.usuario)}</small></span>
        <span class="user-row-actions">
          <button type="button" class="phone-secondary-btn" data-edit="${u.id}">${u.yo ? "Mi cuenta" : "Editar"}</button>
          ${!u.yo && !soloUno ? `<button type="button" class="user-delete" data-del="${u.id}" aria-label="Eliminar a ${esc(u.nombre)}">Eliminar</button>` : ""}
        </span>
      </article>`).join("") || '<p class="user-loading">No hay usuarios.</p>';
  }

  function abrir(u = null) {
    modo = u ? "editar" : "nuevo";
    $("userForm").reset();
    $("userId").value = u?.id || "";
    $("userModalKicker").textContent = u ? "Modificar usuario" : "Nuevo usuario";
    $("userModalTitle").textContent = u ? (u.yo ? "Mi cuenta" : `Editar a ${u.nombre}`) : "Registrar usuario";
    $("userPassLabel").textContent = u ? "Nueva contraseña (opcional)" : "Contraseña *";
    $("userName").value = u?.nombre || "";
    $("userUser").value = u?.usuario || "";
    $("userUser").disabled = Boolean(u);
    $("userSubmit").textContent = u ? "Guardar cambios" : "Registrar usuario";
    $("userModal").classList.add("open"); $("userModal").setAttribute("aria-hidden", "false"); document.body.classList.add("modal-open");
    (u ? $("userName") : $("userUser")).focus();
  }

  function cerrar() {
    $("userModal").classList.remove("open"); $("userModal").setAttribute("aria-hidden", "true"); document.body.classList.remove("modal-open");
  }

  $("userAdd").onclick = () => abrir();
  $("userClose").onclick = cerrar;
  $("userCancel").onclick = cerrar;
  $("userModal").onclick = e => { if (e.target === $("userModal")) cerrar(); };
  document.addEventListener("keydown", e => { if (e.key === "Escape") cerrar(); });

  $("userForm").onsubmit = async e => {
    e.preventDefault();
    const error = $("userError");
    error.textContent = "";
    const pass = $("userPass").value, pass2 = $("userPass2").value;
    if (pass !== pass2) { error.textContent = "Las contraseñas no coinciden."; return; }
    if (modo === "nuevo" && !pass) { error.textContent = "Escribí una contraseña para el usuario nuevo."; return; }
    const boton = $("userSubmit");
    boton.disabled = true;
    try {
      if (modo === "nuevo") {
        usuarios = await api.pedir("backend/usuarios.php", { method: "POST", cuerpo: {
          usuario: $("userUser").value.trim(), nombre: $("userName").value.trim(), contrasena: pass, actual: $("userActual").value } });
        api.avisar("Usuario registrado.", "success");
      } else {
        usuarios = await api.pedir(`backend/usuarios.php?id=${encodeURIComponent($("userId").value)}`, { method: "PUT", cuerpo: {
          nombre: $("userName").value.trim(), nueva: pass, actual: $("userActual").value } });
        api.avisar("Cambios guardados.", "success");
      }
      cerrar(); pintar();
    } catch (err) { error.textContent = err.message; }
    finally { boton.disabled = false; }
  };

  $("userList").onclick = async e => {
    const ed = e.target.closest("[data-edit]"), del = e.target.closest("[data-del]");
    if (ed) abrir(usuarios.find(u => String(u.id) === ed.dataset.edit));
    if (del) {
      const u = usuarios.find(x => String(x.id) === del.dataset.del);
      if (!u || !confirm(`¿Eliminar a ${u.nombre} (@${u.usuario})? Ya no podrá entrar al panel.`)) return;
      const actual = prompt("Para confirmar, escribí TU contraseña actual:");
      if (!actual) return;
      try {
        usuarios = await api.pedir(`backend/usuarios.php?id=${u.id}`, { method: "DELETE", cuerpo: { actual } });
        pintar(); api.avisar("Usuario eliminado.", "info");
      } catch (err) { api.avisar(err.message, "error"); }
    }
  };

  cargar();
})();
