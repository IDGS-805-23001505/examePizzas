let filaSeleccionada = null;

function seleccionarFila(fila) {
    if (filaSeleccionada)
        filaSeleccionada.classList.remove('fila-seleccionada');
    fila.classList.add('fila-seleccionada');
    filaSeleccionada = fila;
    document.getElementById('indice-quitar').value = fila.dataset.index;
}

function quitarSeleccionada() {
    const indice = document.getElementById('indice-quitar').value;
    if (!indice) {
        alert('Selecciona una pizza');
        return;
    }
    const form = document.getElementById('form-quitar');
    form.action = '/quitar/' + indice;
    form.submit();
}

function actualizarCamposCliente() {
    const nombre = document.getElementById('nombreCompleto');
    const direccion = document.getElementById('direccion');
    const telefono = document.getElementById('telefono');
    const fecha = document.getElementById('fecha');

    document.getElementById('hidden_nombre').value = nombre.value;
    document.getElementById('hidden_direccion').value = direccion.value;
    document.getElementById('hidden_telefono').value = telefono.value;

    document.getElementById('terminar_nombre').value = nombre.value;
    document.getElementById('terminar_direccion').value = direccion.value;
    document.getElementById('terminar_telefono').value = telefono.value;
    document.getElementById('terminar_fecha').value = fecha.value;
}

document.addEventListener('DOMContentLoaded', function() {
    const nombre = document.getElementById('nombreCompleto');
    const direccion = document.getElementById('direccion');
    const telefono = document.getElementById('telefono');
    const fecha = document.getElementById('fecha');

    nombre.addEventListener('input', actualizarCamposCliente);
    direccion.addEventListener('input', actualizarCamposCliente);
    telefono.addEventListener('input', actualizarCamposCliente);
    fecha.addEventListener('change', actualizarCamposCliente);

    actualizarCamposCliente();
});