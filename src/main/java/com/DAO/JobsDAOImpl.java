package com.DAO;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.entity.Jobs;

public class JobsDAOImpl implements JobsDAO{
private Connection conn;
	
	public JobsDAOImpl(Connection conn) {
		super();
		this.conn=conn;
	}
	
	
	@Override
	public boolean addjobs(Jobs j) {
		boolean f=false;
		try {
			String query="Insert into jobs(title, description, category, status, location) values(?,?,?,?,?)";
			PreparedStatement ps=conn.prepareStatement(query);
			ps.setString(1, j.getTitle());
			ps.setString(2, j.getDescription());
			ps.setString(3, j.getCategory());
			ps.setString(4, j.getStatus());
			ps.setString(5, j.getLocation());
			ps.setString(3, j.getCategory());
			
			int i=ps.executeUpdate();
			
			if(i==1) f=true;
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}
	
	
	@Override
	public List<Jobs> getAllJobs() {
		List<Jobs> list=new ArrayList<Jobs>();
		Jobs jobs=null;
		
		try {
			String query="Select * from jobs order by idjobs desc";
			PreparedStatement ps=conn.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				jobs=new Jobs();
				jobs.setId(rs.getInt(1));
				jobs.setTitle(rs.getString(2));
				jobs.setDescription(rs.getString(3));
				jobs.setCategory(rs.getString(4));
				jobs.setStatus(rs.getString(5));
				jobs.setLocation(rs.getString(6));
				jobs.setPublishDate(rs.getTimestamp(7)+"");
				list.add(jobs);
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return list;
	}
	
	@Override
	public Jobs getJobById(int id) {
		Jobs jobs=null;
		
		try {
			String query="Select * from jobs where idjobs="+id;
			PreparedStatement ps=conn.prepareStatement(query);
			ResultSet rs=ps.executeQuery();
			while(rs.next()) {
				jobs=new Jobs();
				jobs.setId(rs.getInt(1));
				jobs.setTitle(rs.getString(2));
				jobs.setDescription(rs.getString(3));
				jobs.setCategory(rs.getString(4));
				jobs.setStatus(rs.getString(5));
				jobs.setLocation(rs.getString(6));
				jobs.setPublishDate(rs.getTimestamp(7)+"");
				
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return jobs;
	}


	@Override
	public boolean updatejob(int id,String title, String description, String location, String category, String status) {
		boolean f=false;
			
		try{
			String query="UPDATE jobs SET title = ?, description = ?, category = ?, status = ?, location = ? WHERE idjobs ="+id;
			PreparedStatement ps=conn.prepareStatement(query);
			ps.setString(1,title);
			ps.setString(2, description);
			ps.setString(3, category);
			ps.setString(4, status);
			ps.setString(5, location);
			
			int i=ps.executeUpdate();
			if(i==1) {
				f=true;
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}

	@Override
	public boolean deleteJob(int id) {
		boolean f=false;
		try {
			String query = "DELETE FROM jobs WHERE idjobs ="+id;
			PreparedStatement preparedStatement = conn.prepareStatement(query);
			int i=preparedStatement.executeUpdate();

			if(i==1) {
				f=true;
			}
		
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return f;
	}

	
}