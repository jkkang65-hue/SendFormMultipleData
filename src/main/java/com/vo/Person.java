package com.vo;

public class Person {
	int id;
	String name;
	String sex;
	int age;

	public Person() {
		
	}
	
	public Person(String name, String sex, int age) {
		this.name = name;
		this.sex = sex;
		this.age = age;
	}

	public int getId() {
		return id;
	}
	
	public void setId(int id) {
		this.id = id;
	}
	
	public String getName() {
		return name;
	}
	
	public void setName(String name) {
		this.name = name;
	}

	public String getSex() {
		return sex;
	}

	public void setSex(String sex) {
		this.sex = sex;
	}

	public int getAge() {
		return age;
	}

	public void setAge(int age) {
		this.age = age;
	}

	@Override
	public String toString() {
		//return "Person [id=" + id + ", name=" + name + "]";
		return "Id: " + id + ",  Name: " + name + ", Sex: " + sex + ", Age: " + age;
	}	
}