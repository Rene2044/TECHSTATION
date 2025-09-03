<%@ Page Title="Registro" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="TipicosYeams.Registro" %>

<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Registro
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .registro-page {
            min-height: calc(100vh - 200px);
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #f8f9fa 0%, #ffeaea 100%);
            padding: 2rem 0;
        }

        .registro-container {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 40px;
            width: 500px;
            box-shadow: 0 8px 32px rgba(230, 57, 70, 0.1);
            font-family: 'Poppins', sans-serif;
            animation: fadeInUp 0.8s ease-out;
            position: relative;
            overflow: hidden;
        }

        .registro-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #e63946, #ffb3b3);
        }

        .registro-container h2 {
            text-align: center;
            color: #e63946;
            margin-bottom: 30px;
            font-size: 2rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
        }

        .form-row {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
            flex: 1;
        }

        .form-group label {
            font-weight: 500;
            display: block;
            margin-bottom: 8px;
            color: #444;
            font-size: 0.95rem;
        }

        .form-group input {
            width: 100%;
            padding: 12px 15px 12px 45px;
            border-radius: 12px;
            border: 2px solid #eee;
            font-size: 1rem;
            transition: all 0.3s ease;
            background: rgba(255, 255, 255, 0.9);
        }

        .form-group input:focus {
            border-color: #e63946;
            box-shadow: 0 0 0 4px rgba(230, 57, 70, 0.1);
            outline: none;
        }

        .form-group i.input-icon {
            position: absolute;
            left: 15px;
            top: 40px;
            color: #e63946;
            font-size: 1.2rem;
        }

        .password-toggle {
            position: absolute;
            right: 15px;
            top: 40px;
            color: #666;
            cursor: pointer;
            transition: all 0.3s ease;
            background: none;
            border: none;
            padding: 0;
            font-size: 1.2rem;
            z-index: 2;
        }

        .password-toggle:hover {
            color: #e63946;
        }

        .password-strength {
            margin-top: 5px;
            height: 4px;
            background: #eee;
            border-radius: 2px;
            overflow: hidden;
        }

        .password-strength-bar {
            height: 100%;
            width: 0;
            transition: all 0.3s ease;
        }

        .strength-weak { background: #ff4444; width: 33.33%; }
        .strength-medium { background: #ffbb33; width: 66.66%; }
        .strength-strong { background: #00C851; width: 100%; }

        .password-requirements {
            margin-top: 5px;
            font-size: 0.8rem;
            color: #666;
        }

        .requirement {
            display: flex;
            align-items: center;
            gap: 5px;
            margin-bottom: 3px;
        }

        .requirement i {
            font-size: 0.8rem;
        }

        .requirement.valid {
            color: #00C851;
        }

        .requirement.invalid {
            color: #ff4444;
        }

        .btn-register {
            width: 100%;
            padding: 14px;
            background: linear-gradient(90deg, #e63946, #ffb3b3);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            margin-bottom: 20px;
            position: relative;
            overflow: hidden;
        }

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(230, 57, 70, 0.2);
        }

        .btn-register::after {
            content: '';
            position: absolute;
            top: -50%;
            left: -50%;
            width: 200%;
            height: 200%;
            background: linear-gradient(
                45deg,
                transparent,
                rgba(255, 255, 255, 0.1),
                transparent
            );
            transform: rotate(45deg);
            transition: all 0.3s ease;
        }

        .btn-register:hover::after {
            transform: rotate(45deg) translate(50%, 50%);
        }

        .login-link {
            text-align: center;
            margin-top: 25px;
            color: #666;
            font-size: 0.95rem;
        }

        .login-link a {
            color: #e63946;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .login-link a:hover {
            color: #b71c1c;
        }

        .error {
            color: #e63946;
            text-align: center;
            margin: 15px 0;
            padding: 10px;
            background: rgba(230, 57, 70, 0.1);
            border-radius: 8px;
            font-size: 0.9rem;
            animation: shake 0.5s ease-in-out;
        }

        .terms-check {
            display: flex;
            align-items: center;
            gap: 8px;
            margin: 20px 0;
            color: #666;
            font-size: 0.9rem;
        }

        .terms-check input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #e63946;
        }

        .terms-check a {
            color: #e63946;
            text-decoration: none;
            font-weight: 500;
        }

        .terms-check a:hover {
            text-decoration: underline;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes shake {
            0%, 100% { transform: translateX(0); }
            25% { transform: translateX(-5px); }
            75% { transform: translateX(5px); }
        }

        @media (max-width: 576px) {
            .registro-container {
                width: 90%;
                padding: 30px 20px;
            }

            .form-row {
                flex-direction: column;
                gap: 0;
            }
        }
    </style>

    <div class="registro-page">
        <div class="registro-container">
            <h2><i class="fas fa-user-plus"></i> Crear Cuenta</h2>

            <div class="form-row">
                <div class="form-group">
                    <label for="txtNombre">Nombre</label>
                    <i class="fas fa-user input-icon"></i>
                    <asp:TextBox ID="txtNombre" runat="server" CssClass="form-control" placeholder="Tu nombre" />
                </div>
                <div class="form-group">
                    <label for="txtApellido">Apellido</label>
                    <i class="fas fa-user input-icon"></i>
                    <asp:TextBox ID="txtApellido" runat="server" CssClass="form-control" placeholder="Tu apellido" />
                </div>
            </div>

            <div class="form-group">
                <label for="txtCorreo">Correo electrónico</label>
                <i class="fas fa-envelope input-icon"></i>
                <asp:TextBox ID="txtCorreo" runat="server" CssClass="form-control" TextMode="Email" placeholder="ejemplo@correo.com" />
            </div>

            <div class="form-group">
                <label for="txtClave">Contraseña</label>
                <i class="fas fa-lock input-icon"></i>
                <asp:TextBox ID="txtClave" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" onkeyup="checkPasswordStrength(this.value)" />
                <button type="button" class="password-toggle" onclick="togglePassword('<%= txtClave.ClientID %>')">
                    <i class="fas fa-eye"></i>
                </button>
                <div class="password-strength">
                    <div class="password-strength-bar" id="passwordStrengthBar"></div>
                </div>
                <div class="password-requirements">
                    <div class="requirement" id="length"><i class="fas fa-circle"></i> Mínimo 8 caracteres</div>
                    <div class="requirement" id="uppercase"><i class="fas fa-circle"></i> Una mayúscula</div>
                    <div class="requirement" id="lowercase"><i class="fas fa-circle"></i> Una minúscula</div>
                    <div class="requirement" id="number"><i class="fas fa-circle"></i> Un número</div>
                </div>
            </div>

            <div class="form-group">
                <label for="txtConfirmarClave">Confirmar contraseña</label>
                <i class="fas fa-lock input-icon"></i>
                <asp:TextBox ID="txtConfirmarClave" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" onkeyup="checkPasswordMatch()" />
                <button type="button" class="password-toggle" onclick="togglePassword('<%= txtConfirmarClave.ClientID %>')">
                    <i class="fas fa-eye"></i>
                </button>
            </div>

            <div class="terms-check">
                <asp:CheckBox ID="chkTerminos" runat="server" />
                <label for="chkTerminos">Acepto los <a href="#">términos y condiciones</a> y la <a href="#">política de privacidad</a></label>
            </div>

            <asp:Button ID="btnRegistrar" runat="server" CssClass="btn-register" Text="Crear cuenta" OnClick="btnRegistrar_Click" />

            <asp:Label ID="lblMensaje" runat="server" CssClass="error" />

            <div class="login-link">
                ¿Ya tienes una cuenta? <a href="Login.aspx">Inicia sesión aquí</a>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function togglePassword(inputId) {
            var passwordInput = document.getElementById(inputId);
            var toggleButton = document.querySelector(`button[onclick="togglePassword('${inputId}')"] i`);
            
            if (!passwordInput || !toggleButton) {
                console.error('No se encontraron los elementos necesarios');
                return;
            }

            if (passwordInput.type === "password") {
                passwordInput.type = "text";
                toggleButton.classList.remove('fa-eye');
                toggleButton.classList.add('fa-eye-slash');
            } else {
                passwordInput.type = "password";
                toggleButton.classList.remove('fa-eye-slash');
                toggleButton.classList.add('fa-eye');
            }
        }

        function checkPasswordStrength(password) {
            const strengthBar = document.getElementById('passwordStrengthBar');
            const requirements = {
                length: password.length >= 8,
                uppercase: /[A-Z]/.test(password),
                lowercase: /[a-z]/.test(password),
                number: /[0-9]/.test(password)
            };

            // Actualizar indicadores visuales
            Object.keys(requirements).forEach(req => {
                const element = document.getElementById(req);
                if (element) {
                    if (requirements[req]) {
                        element.classList.add('valid');
                        element.classList.remove('invalid');
                        element.querySelector('i').className = 'fas fa-check-circle';
                    } else {
                        element.classList.add('invalid');
                        element.classList.remove('valid');
                        element.querySelector('i').className = 'fas fa-circle';
                    }
                }
            });

            // Calcular fuerza de la contraseña
            const strength = Object.values(requirements).filter(Boolean).length;
            if (strengthBar) {
                strengthBar.className = 'password-strength-bar';
                if (strength <= 2) {
                    strengthBar.classList.add('strength-weak');
                } else if (strength === 3) {
                    strengthBar.classList.add('strength-medium');
                } else {
                    strengthBar.classList.add('strength-strong');
                }
            }
        }

        function checkPasswordMatch() {
            const password = document.getElementById('<%= txtClave.ClientID %>').value;
            const confirmPassword = document.getElementById('<%= txtConfirmarClave.ClientID %>').value;
            const confirmInput = document.getElementById('<%= txtConfirmarClave.ClientID %>');

            if (confirmPassword) {
                if (password === confirmPassword) {
                    confirmInput.style.borderColor = '#00C851';
                } else {
                    confirmInput.style.borderColor = '#ff4444';
                }
            } else {
                confirmInput.style.borderColor = '#eee';
            }
        }
    </script>

</asp:Content>
