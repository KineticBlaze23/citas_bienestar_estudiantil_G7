document.addEventListener("DOMContentLoaded", () => {
  const loginForm = document.getElementById("loginForm");
  if (loginForm) {
    loginForm.addEventListener("submit", (e) => {
      e.preventDefault();
      const rol = document.getElementById("rol").value;
      window.location.href = rol === "gestor" ? "gestor.html" : "estudiante.html";
    });
  }

  const citaForm = document.getElementById("citaForm");
  if (citaForm) {
    citaForm.addEventListener("submit", (e) => {
      e.preventDefault();
      alert("Estructura inicial: solicitud registrada para validación en backend.");
    });
  }
});