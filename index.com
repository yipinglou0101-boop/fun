<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Chocolate?</title>

<style>
body{
    margin:0;
    font-family:Arial, sans-serif;
    background:linear-gradient(#ffd6e7,#fff8d6);
    overflow:hidden;
}

.container{
    text-align:center;
    margin-top:120px;
}

h1{
    font-size:3em;
}

button{
    padding:15px 35px;
    font-size:24px;
    border:none;
    border-radius:15px;
    cursor:pointer;
    transition:0.3s;
}

#yes{
    background:#4CAF50;
    color:white;
    margin-right:20px;
}

#no{
    background:#f44336;
    color:white;
    position:absolute;
}

#message{
    margin-top:80px;
    font-size:150px;
}
</style>
</head>

<body>

<div class="container">
<h1>🍫 Can you let me eat chocolate?</h1>

<button id="yes">Yes</button>
<button id="no">No</button>

<div id="message"></div>
</div>

<script>
const yes=document.getElementById("yes");
const no=document.getElementById("no");
const message=document.getElementById("message");

let noCount=0;
let yesSize=1;

// Put the No button in its starting place.
no.style.left="55%";
no.style.top="240px";

yes.onclick=function(){
    document.body.innerHTML=
    "<div style='display:flex;justify-content:center;align-items:center;height:100vh;font-size:180px;flex-direction:column;'>🥳<h1>Thank You!</h1></div>";
};

no.onclick=function(){

    noCount++;

    // Move No button to a random place.
    let x=Math.random()*(window.innerWidth-140);
    let y=Math.random()*(window.innerHeight-80);

    no.style.left=x+"px";
    no.style.top=y+"px";

    // Make Yes button bigger.
    yesSize+=0.25;
    yes.style.transform="scale("+yesSize+")";

    if(noCount>=5){
        document.body.innerHTML=
        "<div style='display:flex;justify-content:center;align-items:center;height:100vh;font-size:180px;flex-direction:column;'>😢<h1>Please...</h1></div>";
    }
};
</script>

</body>
</html>
