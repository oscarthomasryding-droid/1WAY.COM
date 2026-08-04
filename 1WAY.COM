<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>ONE WAY | Ride Your Own Line</title>

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:Arial, Helvetica, sans-serif;
}

html{
    scroll-behavior:smooth;
}

body{
    background:#050505;
    color:white;
}


/* NAVBAR */

.navbar{
    position:fixed;
    top:0;
    width:100%;
    padding:25px 7%;
    display:flex;
    justify-content:space-between;
    align-items:center;
    z-index:10;
    background:rgba(0,0,0,.45);
    backdrop-filter:blur(10px);
}


.logo{
    font-size:30px;
    font-weight:900;
    letter-spacing:5px;
}


nav a{
    color:white;
    text-decoration:none;
    margin:0 20px;
    font-weight:bold;
}


.cart{
    background:white;
    color:black;
    padding:12px 20px;
    border-radius:30px;
}



/* HERO */

.hero{

    height:100vh;
    position:relative;
    display:flex;
    align-items:center;
    padding-left:8%;
    overflow:hidden;

}


.hero video{

    position:absolute;
    width:100%;
    height:100%;
    object-fit:cover;
    z-index:-2;

}


.overlay{

    position:absolute;
    inset:0;
    background:
    linear-gradient(
    90deg,
    rgba(0,0,0,.85),
    rgba(0,0,0,.2)
    );

    z-index:-1;

}


.hero h1{

    font-size:80px;
    letter-spacing:15px;
    animation:fade 1s;

}


.hero h2{

    font-size:60px;
    margin:20px 0;

}


.hero p{

    max-width:450px;
    font-size:20px;
    color:#ddd;

}


button{

    margin-top:30px;
    padding:16px 40px;
    border:none;
    border-radius:40px;
    font-weight:bold;
    cursor:pointer;

}


button:hover{

    transform:scale(1.05);

}


/* PRODUCTS */


section{

    padding:100px 8%;

}


.title{

    font-size:45px;
    margin-bottom:50px;

}


.products{

    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
    gap:30px;

}


.card{

    background:#111;
    padding:25px;
    border-radius:20px;
    transition:.3s;

}


.card:hover{

    transform:translateY(-10px);

}


.card img{

    width:100%;
    border-radius:15px;

}


.card h3{

    margin-top:20px;

}



/* STORY */

.story{

    text-align:center;
    background:#0b0b0b;

}


.story p{

    max-width:700px;
    margin:auto;
    color:#ccc;
    font-size:20px;

}



/* COMMUNITY */


.community{

    text-align:center;

}



/* FOOTER */


footer{

    padding:50px;
    text-align:center;
    background:black;

}




@keyframes fade{

from{
opacity:0;
transform:translateY(40px);
}

to{
opacity:1;
transform:none;
}

}



/* MOBILE */


@media(max-width:700px){

.navbar nav{

display:none;

}


.hero h1{

font-size:45px;

}


.hero h2{

font-size:35px;

}

}


</style>

</head>


<body>


<header class="navbar">

<div class="logo">
ONE WAY
</div>


<nav>

<a href="#shop">Shop</a>
<a href="#story">Story</a>
<a href="#community">Community</a>

</nav>


<div class="cart">
🛒
</div>


</header>




<section class="hero">


<video autoplay muted loop>

<!-- Put your MTB video here -->

<source src="" type="video/mp4">

</video>


<div>

<h1>
ONE WAY
</h1>


<h2>
RIDE YOUR<br>
OWN LINE.
</h2>


<p>
Premium MTB clothing for riders who create their own path.
</p>


<button>
SHOP NOW
</button>


</div>


</section>





<section id="shop">


<h2 class="title">
FEATURED DROP
</h2>


<div class="products">


<div class="card">

<img src="https://via.placeholder.com/500">

<h3>
Gravity Jersey
</h3>

<p>
$79
</p>

</div>



<div class="card">

<img src="https://via.placeholder.com/500">

<h3>
Enduro Pants
</h3>

<p>
$119
</p>

</div>




<div class="card">

<img src="https://via.placeholder.com/500">

<h3>
Rider Hoodie
</h3>

<p>
$89
</p>

</div>



</div>


</section>





<section class="story" id="story">


<h2 class="title">
BUILT DIFFERENT
</h2>


<p>

ONE WAY is made for riders who don't follow.
Every jump, every corner, every line is yours.

</p>


</section>






<section class="community" id="community">

<h2 class="title">
JOIN THE RIDE
</h2>


<p>
#ONEWAY
</p>


</section>






<footer>

<h2>
ONE WAY
</h2>

<p>
Ride Your Own Line.
</p>


</footer>




<script>


window.addEventListener(
"scroll",
()=>{

document.querySelector(".navbar")
.style.background=
window.scrollY>50 ?
"black":
"rgba(0,0,0,.45)";

}

);



</script>



</body>
</html>
