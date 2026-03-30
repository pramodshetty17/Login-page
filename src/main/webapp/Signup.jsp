<!DOCTYPE html>
<html>
<head>
<title>Signup</title>

<style>
*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins', sans-serif;
}

body{
    height:100vh;
    background: linear-gradient(135deg,#ff9a9e,#fad0c4);
    display:flex;
    justify-content:center;
    align-items:center;
}

.container{
    backdrop-filter: blur(15px);
    background: rgba(255,255,255,0.15);
    padding:40px;
    border-radius:15px;
    box-shadow:0 8px 32px rgba(0,0,0,0.2);
    width:320px;
    text-align:center;
    color:white;
    animation: slideIn 1s ease;
}

@keyframes slideIn{
    from{opacity:0; transform:translateX(-20px);}
    to{opacity:1; transform:translateX(0);}
}

h2{
    margin-bottom:20px;
}

.input-group{
    position:relative;
    margin:20px 0;
}

.input-group input{
    width:100%;
    padding:10px;
    border:none;
    outline:none;
    border-radius:8px;
    background:rgba(255,255,255,0.3);
    color:white;
}

.input-group label{
    position:absolute;
    left:10px;
    top:10px;
    font-size:14px;
    color:#eee;
    transition:0.3s;
}

.input-group input:focus + label,
.input-group input:valid + label{
    top:-15px;
    font-size:12px;
    color:#fff;
}

button{
    width:100%;
    padding:10px;
    border:none;
    border-radius:8px;
    background:#ff758c;
    color:white;
    font-size:16px;
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    background:#ff416c;
}

p{
    margin-top:15px;
}

a{
    color:white;
    font-weight:bold;
    text-decoration:none;
}

.error{
    color:#ff4d4d;
    font-weight:bold;
    margin-bottom:10px;
}
</style>

</head>
<body>

<div class="container">
<h2>Create Account</h2>

<form action="Signup" method="post">
    <div class="input-group">
        <input type="text" name="uname" required>
        <label>Username</label>
    </div>

   <div class="input-group">
        <input type="password" name="pass" required
        pattern="^(?=.*[A-Z])(?=.*[0-9])(?=.*[@#$%^&+=!]).{8,}$"
        title="Min 8 chars, 1 Capital, 1 Number, 1 Symbol">
        <label>Password</label>
    </div>

    <button type="submit">Signup</button>
</form>

<p>Already have account? <a href="login.jsp">Login</a></p>
</div>

</body>
</html>