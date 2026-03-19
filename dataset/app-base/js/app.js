const tareas = [];

function agregarTarea(titulo, descripcion, prioridad) {
    const tarea = {
        id: Date.now(),
        titulo: titulo,
        descripcion: descripcion,
        prioridad: prioridad,
        completada: false,
        fecha: new Date().toLocaleDateString('es-ES')
    };
    tareas.push(tarea);
    renderizarTareas();
    return tarea;
}

function eliminarTarea(id) {
    const index = tareas.findIndex(t => t.id === id);
    if (index !== -1) {
        tareas.splice(index, 1);
        renderizarTareas();
    }
}

function completarTarea(id) {
    const tarea = tareas.find(t => t.id === id);
    if (tarea) {
        tarea.completada = !tarea.completada;
        renderizarTareas();
    }
}

function renderizarTareas() {
    const container = document.getElementById('tareas-container');
    if (!container) return;

    container.innerHTML = '';

    tareas.forEach(tarea => {
        const div = document.createElement('div');
        div.className = 'tarea';
        div.innerHTML = `
            <div class="info">
                <h3>${tarea.titulo}</h3>
                <p>${tarea.descripcion} — ${tarea.fecha}</p>
            </div>
            <span class="prioridad ${tarea.prioridad}">${tarea.prioridad}</span>
        `;
        container.appendChild(div);
    });
}

document.addEventListener('DOMContentLoaded', function() {
    const form = document.getElementById('form-tarea');
    if (form) {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            const titulo = document.getElementById('titulo').value;
            const descripcion = document.getElementById('descripcion').value;
            const prioridad = document.getElementById('prioridad').value;
            agregarTarea(titulo, descripcion, prioridad);
            form.reset();
        });
    }
});
