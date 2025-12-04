package com.Tech.Blog.Entities;

public class Categery {

	private int cid;
	private String name;
	private String description;
	

	public Categery(int cid, String name, String description) 
	{
		super();
		this.cid = cid;
		this.name = name;
		this.description = description;
	}


	public Categery() {
		
	}


	public Categery(String name, String description) {

		this.name = name;
		this.description = description;
	}


	public int getCid() {
		return cid;
	}


	public void setCid(int cid) {
		this.cid = cid;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getDescription() {
		return description;
	}


	public void setDescription(String description) {
		this.description = description;
	}
	
}

