package com.dao;

import java.util.List;
import java.util.Map;

import com.vo.Person;

public interface PersonDaoImpl {
	List<Person>		selectAll();
	List<Person>		selectAllLimit(int offset, int recordsPerPage);
	Person				selectById(int id);
	int					selectCount();
	
	int insert(Person person);
	int insertList(Map<String, Object> map);
	int insertList2(Map<String, Object> map);
	
	void update(Person person);
	int delete(int id);
}