<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="utf-8">
<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>CountryDetails</title>
<link rel="stylesheet"
	href="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.0/css/bootstrap.min.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.4/jquery.min.js"></script>
<script
	src="https://maxcdn.bootstrapcdn.com/bootstrap/4.5.0/js/bootstrap.min.js"></script>
<style type="text/css">
.main-form, .profile-area {
	width: 340px;
}

.main-form {
	margin: 50px auto 0px;
}

.profile-area {
	margin: 10px auto;
}

.main-form section, .profile-area section {
	margin-bottom: 15px;
	background: #f7f7f7;
	box-shadow: 0px 2px 2px rgba(0, 0, 0, 0.3);
}

.main-form section {
	padding: 30px;
}

.profile-area section {
	padding: 30px 30px 30px;
}

.profile area section>div {
	text-align: center;
}

.
main-form h3 {
	margin: 0 0 15px;
}

.form-control, .btn {
	min-height: 38px;
	border-radius: 2px;
}

.btn {
	font-size: 15px;
	font-weight: bold;
}

.hideElement {
	display: none;
}
</style>
</head>
<body>
	<div class="main-form" id="main-form">
		<section>
			<h5 class="text-center">Enter your capital</h5>
			<div class="form-group">
				<input id="capital" type="text" class="form-control"
					placeholder="Enter Capital here---" required>
			</div>
			<div class="form-group">
				<button onclick=loadData() class="btn btn-primary btn-block">Find
					Capital Details</button>
			</div>
		</section>
	</div>
	<div class="profile-area hideElement" id="profile-area">
		<section>
			<div id="loader" class="hideElement">
				<div class="spinner-border" role="status">
					<span class="sr-only">Loading.....</span>
				</div>
			</div>
			<div id="profile" class="hideElement">
				<br>
				<br>
				<!--<p><strong>Country   :</strong><span id="country"></span></p>-->
				<p>
					<strong>Region :</strong><span id="region"></span>
				<p>
				<p>
					<strong>SubRegion : </strong><span id="subRegion"></span>
				</p>
				<p>
					<strong>Area : </strong><span id="area"></span>
				</p>
				<p>
					<strong>Population: </strong><span id="population"></span>
				</p>
				<p>
					<strong>Languages: </strong><span id="languages"></span>
				</p>
			</div>
		</section>
	</div>
</body>
<script>
 function loadData(){
	 document.getElementById("profile-area").classList.remove("hideElement");
	 document.getElementById("loader").classList.remove("hideElement");
	 document.getElementById("profile").classList.add("hideElement");
	 
	 var capital = document.getElementById("capital").value;
	 
	 //var otherCurrency1,otherCurrency2; 
     if(capital != "" && capital != null) { 
         var xhttp = new XMLHttpRequest(); 
         xhttp.onreadystatechange = function() { 
             if (this.readyState == 4 && this.status == 200) { 
                 var jsonResponse = JSON.parse(this.responseText); 
                 document.getElementById("capital").innerHTML = jsonResponse.capital; 
                 //document.getElementById("name").innerHTML = jsonResponse.name;
                 document.getElementById("region").innerHTML = jsonResponse.region; 
                 document.getElementById("subRegion").innerHTML = jsonResponse.subRegion; 
                 document.getElementById("area").innerHTML = jsonResponse.area; 
                 document.getElementById("population").innerHTML = jsonResponse.population; 

                 var languages = jsonResponse.languages;
                 var languagesText = "";
                 for (var key in languages) {
                   if (languages.hasOwnProperty(key)) {
                     languagesText += languages[key] + " (" + key + "), ";
                   }
                 }
                 languagesText = languagesText.slice(0, -2); // Remove the trailing comma and space
                 document.getElementById("languages").innerHTML = languagesText;
                 
                 document.getElementById("loader").classList.add("hideElement"); 
                 document.getElementById("profile").classList.remove("hideElement"); 
             } 
         }; 
         xhttp.open("GET", "getCountryDetailsByCapital?capital=" + capital, true); 
         xhttp.send(); 
         console.log("done"); 
     } else { 
         console.log("Enter capital...") 
     } 
 } 
 
 </script>
</html>