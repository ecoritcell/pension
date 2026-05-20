package com.itcbbs.pension.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.itcbbs.pension.dao.PensionerHistory;

@Repository
public interface PenHistoryRepository
        extends JpaRepository<PensionerHistory, Long> {
}
