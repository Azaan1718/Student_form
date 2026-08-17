<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
    <link rel="stylesheet" href="index.css">
</head>
<body>
    
    <form action="StudentServlet" method="post">
    <div class="page">
       <div class="heading">Student Data Form</div>
       <div class="school">
        <label for="schoolname">School name : </label>
            <select name="schoolname" id="schoolname">
                <option value="Nagarjuna model School">Nagarjuna Model School</option>
            </select>
       </div>
       <div class="nametext">
        <div class="name">
        <label for="firstname">First Name : </label>
        <input type="text" placeholder="Enter your first name" name="firstname" id="firstname">
       </div>
       <div class="name">
        <label for="lastname">Last Name (Family or Surname): </label>
        <input type="text" placeholder="Enter your last name" name="lastname" id="firstname">
       </div>
       </div>

       <div class="box2">
        <div class="gender">
        <label for="gender">Gender : </label>
        <select id="gender" name="gender">
            <option value="Male">Male</option>
             <option value="Female">Female</option>
        </select>
        </div>
       <div class="gender">
        <label for="aspiration">Aspiration : </label>
        <input type="text" placeholder="Enter your aspiration" name="aspiration" id="aspiration">
       </div>
       </div>

       <div class="standard">
        <div class="class">
        <label for="class">Class : </label>
        <select id="class" name="classno">
            <option value="" selected disabled>--Select--</option>
            <option value="6">6th</option>
            <option value="7">7th</option>
            <option value="8">8th</option>
            <option value="9">9th</option>
            <option value="10">10th</option>
        </select>
        </div>
       <div class="class">
        <label for="section">Section : </label>
        <input type="text" placeholder="Enter your section" name="section" id="section">
       </div>
       </div>

       <div class="emailbox">
        <div class="email">
        <label for="email">Email id : </label>
        <input type="text" placeholder="Enter your Email id" name="emailid" id="emailid">
       </div>
       <div class="leaderbox">
        <label for="leader" id="leaderlabel">Is team leader </label>
        <input type="checkbox" name="position" id="leader" value="yes">
       </div>
       </div>

       <div class="comments">
            <label for="comments">Comments(Skill,Courses,Competitions,etc..) : </label>
            <textarea id="comments" name="comments" placeholder="Enter your comments"></textarea>
       </div>

       <div class="guardian">
        <div>Guardian</div>
        <input type="text" name="guardianname" placeholder="Guardian name">
        <input type="text" name="relation" placeholder="Relation">
        <input type="text" name="guardianemail" placeholder="Email">
       </div>

       <div>
        <button type="submit">Add</button>
       </div>
       

    </div>
    </form>
</body>
</html>