package com.DAO;

import java.util.List;

import com.entity.Jobs;

public interface JobsDAO {
	public boolean addjobs(Jobs j);
	public List<Jobs> getAllJobs();
	public Jobs getJobById(int id);
	
	public boolean updatejob(int id,String title, String description, String location, String category, String status);
	public boolean deleteJob(int id);
	
}
