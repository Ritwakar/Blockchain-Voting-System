var express = require('express');
var router = express.Router();
var db=require('../database');
var app = express();
app.use(express.urlencoded());
app.set('view engine', 'ejs');
app.use(express.static('public'))
app.use('/css',express.static(__dirname + 'public/css'))

// to display registration form 
router.get('/register', function(req, res, next) {
  res.render('registration-form.ejs');
});


// to store user input detail on post request
router.post('/register', function(req, res, next) {
    var firstname = req.body.first_name;
    var name = firstname.split(" ");
    
    // Check password match before creating inputData
    if (req.body.password !== req.body.confirm_password) {
        return res.render('registration-form.ejs', {
            alertMsg: "Password & Confirm Password do not match"
        });
    }

    let inputData = {
        first_name: name[0],
        last_name: name[1],
        email_address: req.body.email_address,
        gender: req.body.gender,
        password: req.body.password
    }

    // Check if email exists first
    var sql = 'SELECT * FROM user_accounts WHERE email_address = ?';
    db.query(sql, [inputData.email_address], function(err, result) {
        if (err) {
            return res.render('registration-form.ejs', {
                alertMsg: "An error occurred. Please try again."
            });
        }

        // If email exists
        if (result.length > 0) {
            return res.render('registration-form.ejs', {
                alertMsg: "This email address is already registered."
            });
        }

        // Insert new user
        var sql = 'INSERT INTO user_accounts SET ?';
        db.query(sql, inputData, function(err, data) {
            if (err) {
                return res.render('registration-form.ejs', {
                    alertMsg: "Registration failed. Please try again."
                });
            }
            return res.render('registration-form.ejs', {
                alertMsg: "You are successfully registered"
            });
        });
    });
});

module.exports = router;

