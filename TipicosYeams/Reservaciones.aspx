<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reservaciones.aspx.cs" Inherits="TipicosYeams.Reservaciones" MasterPageFile="~/PaginaMaestra.Master" %>

<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Reservaciones
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .reservaciones-page {
            min-height: calc(100vh - 200px);
            background: linear-gradient(135deg, #f8f9fa 0%, #ffeaea 100%);
            padding: 2rem 0;
        }

        .reservaciones-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 1rem;
        }

        .section-title {
            text-align: center;
            color: #e63946;
            margin-bottom: 2rem;
            font-size: 2.5rem;
            font-weight: 700;
            position: relative;
            padding-bottom: 1rem;
        }

        .section-title::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 100px;
            height: 3px;
            background: linear-gradient(90deg, #e63946, #ffb3b3);
            border-radius: 3px;
        }

        .reservation-card {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 8px 32px rgba(230, 57, 70, 0.1);
            margin-bottom: 2rem;
            transition: transform 0.3s ease;
        }

        .reservation-card:hover {
            transform: translateY(-5px);
        }

        .form-group {
            margin-bottom: 1.5rem;
            position: relative;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            color: #444;
            font-weight: 500;
            font-size: 0.95rem;
        }

        .form-control {
            width: 100%;
            padding: 0.8rem 1rem;
            border: 2px solid #eee;
            border-radius: 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
        }

        .form-control:focus {
            border-color: #e63946;
            box-shadow: 0 0 0 4px rgba(230, 57, 70, 0.1);
            outline: none;
        }

        .btn {
            padding: 0.8rem 1.5rem;
            border: none;
            border-radius: 12px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-primary {
            background: linear-gradient(90deg, #e63946, #ffb3b3);
            color: white;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(230, 57, 70, 0.2);
        }

        .btn-secondary {
            background: #6c757d;
            color: white;
        }

        .btn-secondary:hover {
            background: #5a6268;
            transform: translateY(-2px);
        }

        .btn-warning {
            background: #ffc107;
            color: #000;
        }

        .btn-warning:hover {
            background: #e0a800;
            transform: translateY(-2px);
        }

        .btn-danger {
            background: #dc3545;
            color: white;
        }

        .btn-danger:hover {
            background: #c82333;
            transform: translateY(-2px);
        }

        .message {
            padding: 1rem;
            border-radius: 12px;
            margin: 1rem 0;
            font-weight: 500;
        }

        .message-success {
            background: rgba(40, 167, 69, 0.1);
            color: #28a745;
            border: 1px solid #28a745;
        }

        .message-info {
            background: rgba(23, 162, 184, 0.1);
            color: #17a2b8;
            border: 1px solid #17a2b8;
        }

        .message-error {
            background: rgba(220, 53, 69, 0.1);
            color: #dc3545;
            border: 1px solid #dc3545;
        }

        .calendar-container {
            background: white;
            border-radius: 20px;
            padding: 1rem;
            box-shadow: 0 8px 32px rgba(230, 57, 70, 0.1);
        }

        .calendar-container iframe {
            border-radius: 12px;
            box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
        }

        .tabs {
            display: flex;
            gap: 1rem;
            margin-bottom: 2rem;
        }

        .tab {
            padding: 1rem 2rem;
            background: rgba(255, 255, 255, 0.9);
            border-radius: 12px;
            cursor: pointer;
            transition: all 0.3s ease;
            font-weight: 600;
            color: #666;
        }

        .tab.active {
            background: #e63946;
            color: white;
        }

        .tab:hover:not(.active) {
            background: rgba(230, 57, 70, 0.1);
        }

        .tab-content {
            display: none;
        }

        .tab-content.active {
            display: block;
            animation: fadeIn 0.5s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .time-slots {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
            gap: 1rem;
            margin-top: 1rem;
        }

        .time-slot {
            padding: 0.5rem;
            text-align: center;
            border: 2px solid #eee;
            border-radius: 8px;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .time-slot:hover {
            border-color: #e63946;
            background: rgba(230, 57, 70, 0.1);
        }

        .time-slot.selected {
            background: #e63946;
            color: white;
            border-color: #e63946;
        }

        .time-slot.unavailable {
            background: #f8f9fa;
            color: #adb5bd;
            cursor: not-allowed;
            border-color: #dee2e6;
        }

        @media (max-width: 768px) {
            .tabs {
                flex-direction: column;
            }

            .time-slots {
                grid-template-columns: repeat(auto-fill, minmax(80px, 1fr));
            }
        }

        .calendar-custom { border-radius: 16px; box-shadow: 0 4px 24px rgba(230,57,70,0.10); margin: 0 auto; }
    </style>

    <div class="reservaciones-page">
        <div class="reservaciones-container">
            <h1 class="section-title">Reserva tu Cita</h1>

            <div class="tabs">
                <div class="tab active" onclick="showTab('nueva-reserva')">Nueva Cita</div>
                <div class="tab" onclick="showTab('modificar-reserva')">Modificar Cita</div>
                <div class="tab" onclick="showTab('calendario')">Calendario</div>
            </div>

            <div id="nueva-reserva" class="tab-content active">
                <div class="reservation-card">
                    <div class="form-group">
                        <label for="txtFecha">Fecha de Cita</label>
                        <asp:TextBox ID="txtFecha" runat="server" CssClass="form-control" TextMode="Date" onchange="checkAvailability()" />
                    </div>

                    <div class="form-group">
                        <label>Horarios Disponibles</label>
                        <div class="time-slots" id="timeSlots">
                            <!-- Los horarios se cargarán dinámicamente -->
                        </div>
                    </div>

                    <div class="form-group">
                        <label for="ddlPersonas">Número de Personas</label>
                        <asp:DropDownList ID="ddlPersonas" runat="server" CssClass="form-control">
                            <asp:ListItem Text="1 persona" Value="1" />
                            <asp:ListItem Text="2 personas" Value="2" />
                            <asp:ListItem Text="3 personas" Value="3" />
                            <asp:ListItem Text="4 personas" Value="4" />
                            <asp:ListItem Text="5 personas" Value="5" />
                            <asp:ListItem Text="6 personas" Value="6" />
                            <asp:ListItem Text="7 personas" Value="7" />
                            <asp:ListItem Text="8 personas" Value="8" />
                        </asp:DropDownList>
                    </div>

                    <div class="form-group">
                        <label for="txtCorreo">Correo Electrónico</label>
                        <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" TextMode="Email" placeholder="ejemplo@correo.com" />
                    </div>

                    <div class="form-group">
                        <label for="txtTelefono">Teléfono (opcional)</label>
                        <asp:TextBox ID="txtTelefono" runat="server" CssClass="form-control" placeholder="+502 XXXX-XXXX" />
                    </div>

                    <div class="form-group">
                        <label for="txtNotas">Notas Especiales (opcional)</label>
                        <asp:TextBox ID="txtNotas" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" placeholder="Problemas con el dispositivo, tipo de dispositivo a corregir." />
                    </div>

                    <asp:Button ID="btnReservar" runat="server" Text="Confirmar Cita" CssClass="btn btn-primary w-100" OnClick="btnReservar_Click" />
                    <asp:Label ID="lblMensaje" runat="server" CssClass="message" />
                </div>
            </div>

            <div id="modificar-reserva" class="tab-content">
                <div class="reservation-card">
                    <div class="form-group">
                        <label for="txtCorreoModificar">Correo Electrónico</label>
                        <asp:TextBox ID="txtCorreoModificar" runat="server" CssClass="form-control" placeholder="Ingresa el correo de tu cita" />
                    </div>

                    <asp:Button ID="btnBuscarReserva" runat="server" Text="Buscar Cita" CssClass="btn btn-secondary w-100 mb-3" OnClick="btnBuscarReserva_Click" />

                    <asp:Panel ID="pnlModificar" runat="server" Visible="false" CssClass="modify-panel">
                        <div class="form-group">
                            <label>Nueva Fecha</label>
                            <asp:TextBox ID="txtNuevaFecha" runat="server" CssClass="form-control" TextMode="Date" />
                        </div>

                        <div class="form-group">
                            <label>Nuevo Horario</label>
                            <div class="time-slots" id="newTimeSlots">
                                <!-- Los horarios se cargarán dinámicamente -->
                            </div>
                        </div>

                        <div class="form-group">
                            <label>Número de Personas</label>
                            <asp:DropDownList ID="ddlNuevasPersonas" runat="server" CssClass="form-control">
                                <asp:ListItem Text="1 persona" Value="1" />
                                <asp:ListItem Text="2 personas" Value="2" />
                                <asp:ListItem Text="3 personas" Value="3" />
                                <asp:ListItem Text="4 personas" Value="4" />
                                <asp:ListItem Text="5 personas" Value="5" />
                                <asp:ListItem Text="6 personas" Value="6" />
                                <asp:ListItem Text="7 personas" Value="7" />
                                <asp:ListItem Text="8 personas" Value="8" />
                            </asp:DropDownList>
                        </div>

                        <div class="form-group">
                            <label for="txtNuevasNotas">Notas Especiales</label>
                            <asp:TextBox ID="txtNuevasNotas" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
                        </div>

                        <div class="d-flex gap-2">
                            <asp:Button ID="btnActualizarReserva" runat="server" Text="Actualizar Cita" CssClass="btn btn-warning flex-grow-1" OnClick="btnActualizarReserva_Click" />
                            <asp:Button ID="btnCancelarReserva" runat="server" Text="Cancelar Cita" CssClass="btn btn-danger flex-grow-1" OnClick="btnCancelarReserva_Click" />
                        </div>
                    </asp:Panel>

                    <asp:Label ID="lblModificarMensaje" runat="server" CssClass="message" />
                </div>
            </div>

            <div id="calendario" class="tab-content">
                <div class="calendar-container">
                    <h3 class="text-center mb-4">Calendario de Disponibilidad</h3>
                    <asp:Calendar ID="calReservas" runat="server" CssClass="calendar-custom" 
                        OnDayRender="calReservas_DayRender" 
                        OnSelectionChanged="calReservas_SelectionChanged" />
                    <asp:Panel ID="pnlDetalleReservas" runat="server" Visible="false" CssClass="mt-3">
                        <h5>Reservas para el <asp:Label ID="lblFechaSeleccionada" runat="server" /></h5>
                        <asp:Literal ID="litDetalleReservas" runat="server" />
                    </asp:Panel>
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function showTab(tabId) {
            // Ocultar todos los tabs
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            document.querySelectorAll('.tab').forEach(tab => {
                tab.classList.remove('active');
            });

            // Mostrar el tab seleccionado
            document.getElementById(tabId).classList.add('active');
            document.querySelector(`.tab[onclick="showTab('${tabId}')"]`).classList.add('active');
        }

        function checkAvailability() {
            const fecha = document.getElementById('<%= txtFecha.ClientID %>').value;
            if (!fecha) return;

            // Aquí iría la llamada al servidor para verificar disponibilidad
            // Por ahora, simularemos algunos horarios disponibles
            const timeSlots = document.getElementById('timeSlots');
            timeSlots.innerHTML = '';

            const horarios = [
                '11:00', '11:30', '12:00', '12:30', '13:00', '13:30',
                '14:00', '14:30', '15:00', '15:30', '16:00', '16:30',
                '17:00', '17:30', '18:00', '18:30', '19:00', '19:30',
                '20:00', '20:30', '21:00', '21:30'
            ];

            horarios.forEach(hora => {
                const slot = document.createElement('div');
                slot.className = 'time-slot';
                slot.textContent = hora;
                slot.onclick = function() {
                    document.querySelectorAll('.time-slot').forEach(s => s.classList.remove('selected'));
                    this.classList.add('selected');
                    // Aquí podrías actualizar un campo oculto con la hora seleccionada
                };
                timeSlots.appendChild(slot);
            });
        }

        // Inicializar el calendario al cargar la página
        document.addEventListener('DOMContentLoaded', function() {
            const today = new Date().toISOString().split('T')[0];
            document.getElementById('<%= txtFecha.ClientID %>').min = today;
            document.getElementById('<%= txtNuevaFecha.ClientID %>').min = today;
        });
    </script>
</asp:Content>


