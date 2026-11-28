use std::fs;
use std::io;

fn administrator(){
    display_file("globacom_db.sql");
}

fn project_manager(){
    display_file("project_tb.sql");
}

fn employee(){
    display_file("staff_tb.sql");
}

fn customer(){
    display_file("customer_tb.sql");
}

fn vendor(){
    display_file("dataplan_tb.sql");
}

fn display_file(filename: &str){
    match fs::read_to_string(filename){
        Ok(contents) => println!("{}", contents),
        Err(error) => println!("Error reading file: {}", error),
    }
}

fn main(){
  loop{
    println!("===== GLOBACOM DATABASE SYSTEM =====");
    println!("1. Administrator");
    println!("2. Project Manager");
    println!("3. Employee");
    println!("4. Customer");
    println!("5. Vendor");
    println!("6. Exit");

    println!("Select your role");

    let mut choice = String::new();

    io::stdin().read_line(&mut choice).expect("failed to read input");

    match choice.trim(){
        "1" => administrator(),
        "2" => project_manager(),
        "3" => employee(),
        "4" => customer(),
        "5" => vendor(),
        "6" => {
            println!("Thank you for using Globacom!");
            break;
        }
        _ => println!("Invalid selection"),
    }

}
}