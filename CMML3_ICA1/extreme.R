# import the functions from model_functions.R first, using source()
subjectnum = 10
Param.df <- data.frame(Subject = 1:subjectnum,
                       a_schema = rep(0.25,subjectnum),
                       h_schema = rep(1000,subjectnum),
                       Beta_N=rep(0.18,subjectnum),
                       Beta_Var= rep(0.25,subjectnum),
                       a_generic  = rep(0.15,subjectnum),
                       h_generic = rep(1500,subjectnum),
                       Beta_gN = rep(0.12,subjectnum),
                       Beta_gVar = rep(0.18,subjectnum),
                       w = rep(0.95,subjectnum),
                       Phi = rep(500,subjectnum),
                       decay_speed = rep(0.995,subjectnum),
                       decay_speed_thres = rep(0.995,subjectnum),
                       thres_item_inter  = rep(2.5,subjectnum),
                       thres_item_final = rep(4.5,subjectnum),
                       thres_schema = rep(8,subjectnum),
                       theta_shift = rep(10, subjectnum),
                       timevar = rep(0.0002,subjectnum),
                       modeltimestep = rep(0.05 ,subjectnum))

library(tidyverse)
res <- simulation(Param.df,
                  "Lc",
                  "painting",
                  save = T,
                  savepath = "res/extreme",
                  sim.mode="whole",
                  scale.confi.init = T)
