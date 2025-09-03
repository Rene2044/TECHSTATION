<%@ Page Title="Login" Language="C#" MasterPageFile="~/PaginaMaestra.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="TipicosYeams.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="title" runat="server">
    Login
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .login-page {
            min-height: calc(100vh - 200px);
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, #f8f9fa 0%, #ffeaea 100%);
            padding: 2rem 0;
        }

        .login-container {
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(10px);
            border-radius: 24px;
            padding: 40px;
            width: 400px;
            box-shadow: 0 8px 32px rgba(230, 57, 70, 0.1);
            font-family: 'Poppins', sans-serif;
            animation: fadeInUp 0.8s ease-out;
            position: relative;
            overflow: hidden;
        }

        .login-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 5px;
            background: linear-gradient(90deg, #e63946, #ffb3b3);
        }

        .login-container h2 {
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

        .form-group {
            margin-bottom: 25px;
            position: relative;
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

        .remember-me {
            display: flex;
            align-items: center;
            gap: 8px;
            margin-bottom: 20px;
            color: #666;
            font-size: 0.9rem;
        }

        .remember-me input[type="checkbox"] {
            width: 18px;
            height: 18px;
            accent-color: #e63946;
        }

        .btn-login {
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
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(230, 57, 70, 0.2);
        }

        .register-link {
            text-align: center;
            margin-top: 25px;
            color: #666;
            font-size: 0.95rem;
        }

        .register-link a {
            color: #e63946;
            text-decoration: none;
            font-weight: 600;
            transition: all 0.3s ease;
        }

        .register-link a:hover {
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

        .social-login {
            margin-top: 25px;
            text-align: center;
        }

        .social-login p {
            color: #666;
            margin-bottom: 15px;
            font-size: 0.9rem;
        }

        .social-buttons {
            display: flex;
            gap: 15px;
            justify-content: center;
        }

        .social-btn {
            width: 45px;
            height: 45px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-size: 1.2rem;
            transition: all 0.3s ease;
            border: none;
            cursor: pointer;
        }

        .social-btn:hover {
            transform: translateY(-3px);
        }

        .facebook { background: #1877f2; }
        .google { background: #db4437; }
        .twitter { background: #1da1f2; }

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

        @media (max-width: 480px) {
            .login-container {
                width: 90%;
                padding: 30px 20px;
            }
        }
    </style>

    <div class="login-page">
        <div class="login-container">
            <h2><i class="fas fa-user-circle"></i> Inicia Sesión</h2>

            <div class="form-group">
                <label for="txtUsuario">Correo electrónico</label>
                <i class="fas fa-envelope input-icon"></i>
                <asp:TextBox ID="txtUsuario" runat="server" CssClass="form-control" placeholder="ejemplo@correo.com" />
            </div>

            <div class="form-group">
                <label for="txtClave">Contraseña</label>
                <i class="fas fa-lock input-icon"></i>
                <asp:TextBox ID="txtClave" runat="server" CssClass="form-control" TextMode="Password" placeholder="••••••••" />
                <button type="button" class="password-toggle" onclick="togglePassword()">
                    <i class="fas fa-eye"></i>
                </button>
            </div>

            <div class="remember-me">
                <asp:CheckBox ID="chkRecordarme" runat="server" />
                <label for="chkRecordarme">Recordarme</label>
            </div>

            <asp:Button ID="btnIngresar" runat="server" CssClass="btn-login" Text="Ingresar" OnClick="btnIngresar_Click" />

            <asp:Label ID="lblMensaje" runat="server" CssClass="error" />

            <div class="social-login">
                <p>O inicia sesión con</p>
                <div class="social-buttons">
                    <button class="social-btn facebook"><i class="fab fa-facebook-f"></i></button>
                    <button class="social-btn google"><i class="fab fa-google"></i></button>
                    <button class="social-btn twitter"><i class="fab fa-twitter"></i></button>
                </div>
            </div>

            <div class="register-link">
                ¿No tienes una cuenta? <a href="Registro.aspx">¡Regístrate aquí!</a>
            </div>
        </div>
    </div>

    <script>
        function togglePassword() {
            var passwordInput = document.getElementById('<%= txtClave.ClientID %>');
            var toggleButton = document.querySelector('.password-toggle i');
            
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
    </script>

</asp:Content>
