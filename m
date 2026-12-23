Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798053145;
	b=LATXMFKCJfFHwVWgNVarRdy+Vk4eMYwDor8mUd2XWP2apGJR36zKek0HFE9GqjdVA4B1
	 1hlA41Fu75cdDUGZnvhvq1fg2q23Pu3ryhvJgsZ7xNau7QLO3O9Yb52xny0qpxWH3ZfGg
	 I+47erQTFPTv0EiGS98EADaLfxZBbs8v2Uezp6WKfzV9HbB2/IxwaPSjWbDPd3PFZS3q2
	 Sy/D6zp8smmtqv4VjIo3rGwC44e458LlUzyHIywsEupyRqryPdHdGrb1mIWvNt+wa/OUR
	 NYOJIopCDutrqvgaBM0MfMbQSM/5drpze9OAlDOzRx5+fR5KYKLRdLkhPexjRLtpekA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798053145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=g1L9Za3UDylAbxRdlOh053DvmO8vcFOwdr37I+Nu8/s=;
	b=irne9adWF3dNR0S8K8F/rAo72aeyFSyfaU0fUba04NPrNLSaUhPWF2fH8vtW75XdfqBQ
	 cSbelN1sPD3vwLoqViV9z3ZJrAsikj4YOmg+LEOXAN6pUQxOZ7lClvRjvvlmSXABHB4zB
	 cFR5eFD7dGOD/qWwniHcWfYnZL3dgDnHZMJFWBdYBppTQBfl4I3C90Q3+NTd/+3CizBOG
	 hnfok0fEky01dgRybhx201bWasth2bIk+pdXhTmjjXTRnB4VAty16LkOC/hnuh0QzTBdH
	 e/M7/lo2Aig9ewoWmePV5Dqjlp76y8MEYUhrmFhs9kAZ+4LCVfcFfWOBGoD/MZNXr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxVkXb+t;
	arc=none smtp.remote-ip=74.125.227.201
Received: from mail-pi2-f9.google.com (mail-pi2-f9.google.com [74.125.227.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94502606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 19:12:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94502606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wxVkXb+t
Received: by mail-pi2-f9.google.com with SMTP id 41be03b00d2f7-ce1b9caefc1so583699a12.1
        for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 11:12:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798053144; x=1798657944; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=g1L9Za3UDylAbxRdlOh053DvmO8vcFOwdr37I+Nu8/s=;
        b=wxVkXb+tkKtfo1vN780HfKP8S2kClwhr9dnJzntoqoht7EHY4pKD6wTd4oH3sK0raU
         sHQ/UsqtF5d2kOBzVVEHLjqhMQzEfYOsbionRlhEzULKtdmjDI465xES2T5hI/kaVHZe
         pgYgEDM7NAqQPp/1WqWXXbZt5dSkbDvidvhpJmJUtg4vd2UrRCyfaprODHIOLR3eBGMI
         Rme18RDcBpj+mTOIZAWE00cMmD7a67Hd1//n0mTKMK9uU+AXJDhDxCinf1FPEvaLilZL
         OQoO5y+eG1UmXdenRpj7ZoIfW2p+sQo3qgdIaU+Xqp8OdS6wAD23z8ZQBHPg5+HQugXR
         Xhvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798053144; x=1798657944;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g1L9Za3UDylAbxRdlOh053DvmO8vcFOwdr37I+Nu8/s=;
        b=WIcba+9L9ABpAcTpN4PxwztSD9zXfuZ3ZUZFFm2cgoMgswvzMqFODltZ5VvPEcyecD
         TKHxuGI+13zjtHMJw2X1UrNlbSz91USgpn2wXum44cNuyB9vDBJXJnYnnqDKuQiE5gA2
         e2HwFA88eWdwVMUfjTc3vg35wDrN1pn6a35CVYi2DLSqxMrYkkfB0wS3NJ/6jZjTakce
         tmB7UHollstIOL5lUdK9mxKV7R0p/wEsNh7fmtjItgifBD4Y37hgvh0E6+UVS/UGN4oo
         g6WAHq5O3N2TAWwJNIlLrhGe20laSp317EZmpC1iRrbb5g4YfYOAy248O7EhpqyeimLB
         SI9Q==
X-Gm-Message-State: AB4q+uFkCeeno0jGBUI8WxLGSdztZ+DNt9ARMFspVaSHD9rFIlyPNNAs
	cKRtlcA9sBeKibIK4ho8jYdyey/lA6+zves+PvgqSUAPbXoMrwPDdG5B94nwQwKb
X-Gm-Gg: AZFdTZf0DhLqLVj+bAdgOl6PdlC2ZnDTMtdksRN+E+nDfP+pCAit89sU+RH2UDYQhZQ
	coceioXoLi2UCBXz84sx/9OglDnsZVCJYSnXHoA3CJLNteL76kVUJ4i6QMbbHEeZ+w1SMkeOkah
	HHg9o2GqMhVb+dOtMHCPG+nzATYeYVWAGtv5yWVyz7LOZk2AvlguX1YXkqsUuI1Kj39Ph+hle4R
	M9Fwd/bzTf/eT2BujK75H4S9PiDaNFv5x63xXEPt9rViQP66Gy4wXom8a688uDyGhbmAOuu9xnu
	d6J7jhe08wB7DrL1ggASLeZQxq2fTfP1C7Z72wk67unyg5GrI2+kpW0rIp6ALSgHvMwXh9zYRLy
	ow0J9mv84pNr3rLIwi/8RmsYT3IzfFNOWxAI3LZRhnjfGFnjnOnFMDczGR3TKJ8MAJrSQIbP+oO
	OXWK1GrjgZi3L3AsyiBndB94GBYIWB8YhI5HckZ7Sqki/uIqXqqNL/fH5IX1ps/eoj3QvlsBcVb
	JsGyh4acZYNmVlgk1j4e9bBz3mroaJ75fzJrj0RgtKBDYorkUJpANo8gwnOON/iyw9nhOSCFhl8
	OKKd3QwBh3SFIyfbEmhkUpS24Wgu23AUJ5jkCHJKbIV9
X-Received: by 2002:a05:6a00:99c:b0:8e0:196e:9c98 with SMTP id d2e1a72fcca58-8f274d9d6d5mr5734758b3a.18.1798053143767;
        Wed, 23 Dec 2026 11:12:23 -0800 (PST)
Received: from localhost ([2a03:2880:9ff:70::])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626ff9dsm11415850b3a.40.2026.12.23.11.12.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 11:12:23 -0800 (PST)
Date: Wed, 23 Dec 2026 11:11:58 -0800
From: Stanislav Fomichev <sdf.kernel@gmail.com>
To: bpf@vger.kernel.org
Cc: kuba@kernel.org
Subject: [ANN] bpf development stats for 7.5
Message-ID: <aywcwCxIdbPF3SnI@devvm16445.scu0.facebook.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Regular development statistics update, similar to Jakub's netdev post:
https://lore.kernel.org/netdev/20261221152440.30aeeab5@kernel.org

Previous cycle:
17 Aug to 21 Oct: 12765 mailing list messages, 65 days, 196 messages per day
815 repo commits (13 commits/day, 41.6% of these are selftests)
https://lore.kernel.org/bpf/atvjtQPh7bRZcVNi@devvm16445.scu0.facebook.com

Current cycle:
21 Oct to 20 Dec: 13473 mailing list messages, 60 days, 225 messages per day
1009 repo commits (17 commits/day, 34.19% of these are selftests)

Highlights
----------

This part is written by an LLM comparing this cycle with the previous one:

 - Review tags got rarer again: 8.7% of the 1009 commits carry
   a Reviewed-by / Acked-by (25.5% in 7.4, 64.4% in 7.3), and 16.4%
   of the patches from non-maintainers (33.1%).
 - Maintainers wrote 57.8% of the commits themselves (44.0%), mostly
   Alexei: 478 commits (71 in 7.4), 163 of the 345 selftests among
   them, and he applied 932 of the 1009.
 - That also drives the better posting efficiency, 4.00 postings per
   merged commit (4.70): Anthropic's 483 commits (479 of them Alexei's)
   took 1.82 each, everyone else got slightly worse, 5.18 (4.97).
 - Review work moved between companies: Meta's review messages halved
   (570 -> 285), while Intel's (63 -> 149) and Google's (90 -> 155)
   grew, and more people reviewed: 276 (240).
 - 108 authors had no earlier kernel commit (70 in 7.4), 29.8% of all
   authors; the number of authors grew 38.5% (262 -> 363).

Developer rankings
------------------

Top reviewers (cs):                  Top reviewers (msg):                
   1 (   ) [30] Alexei Starovoitov      1 (   ) [51] Alexei Starovoitov  
   2 (   ) [ 4] Andrii Nakryiko         2 ( +1) [11] Andrii Nakryiko     
   3 ( +2) [ 3] Jakub Kicinski          3 (+23) [ 6] Peter Zijlstra      
   4 (***) [ 3] Willem de Bruijn        4 (***) [ 5] Willem de Bruijn    
   5 ( +2) [ 3] Tejun Heo               5 ( +1) [ 5] Tejun Heo           
   6 (+16) [ 2] Peter Zijlstra          6 (+22) [ 5] Maciej Fijalkowski  
   7 (+20) [ 2] Maciej Fijalkowski      7 (***) [ 5] Alexander Mikhalitsyn
   8 ( +6) [ 2] Jiayuan Chen            8 (+22) [ 5] David Laight        
   9 (+11) [ 2] Alan Maguire            9 ( -2) [ 4] Jakub Kicinski      
  10 (+14) [ 2] Paolo Abeni            10 (+10) [ 4] Jiayuan Chen        
  11 (+17) [ 2] Christian Brauner      11 (+10) [ 4] Alan Maguire        
  12 ( -3) [ 2] Quentin Monnet         12 ( -3) [ 3] Stanislav Fomichev  
  13 (+19) [ 1] Steven Rostedt         13 (+39) [ 3] Lorenzo Stoakes (ARM)
  14 ( -4) [ 1] Jiri Olsa              14 (***) [ 3] Jan Kara            
  15 (-12) [ 1] Kumar Kartikeya Dwivedi   15 (+12) [ 3] Steven Rostedt      

Top authors (cs):                    Top authors (msg):                  
   1 ( +1) [7] Alexei Starovoitov       1 ( +3) [103] Alexei Starovoitov 
   2 ( -1) [2] Kumar Kartikeya Dwivedi    2 ( +9) [ 41] Christian Brauner  
   3 (***) [2] Sechang Lim              3 (***) [ 28] Jarkko Sakkinen    
   4 (+15) [2] Tiezhu Yang              4 ( -3) [ 25] Kumar Kartikeya Dwivedi
   5 (+33) [2] Vineet Gupta             5 (***) [ 20] Ian Rogers         
   6 ( -2) [2] Jiayuan Chen             6 (***) [ 14] Anton Protopopov   
   7 (***) [2] Björn Töpel              7 (***) [ 14] Björn Töpel        
   8 (***) [2] Chris Mason              8 (***) [ 12] Jiri Olsa          
   9 (+42) [1] Tianyi Gao               9 ( +8) [ 10] Ihor Solodrai      
  10 (+47) [1] Ian Rogers              10 ( -4) [  9] Daniel Borkmann    

Top scores (positive):               Top scores (negative):              
   1 ( +1) [64] Andrii Nakryiko         1 (+11) [142] Christian Brauner  
   2 (***) [40] Willem de Bruijn        2 (***) [112] Jarkko Sakkinen    
   3 (+11) [36] Peter Zijlstra          3 (***) [ 81] Ian Rogers         
   4 (***) [36] Maciej Fijalkowski      4 ( -2) [ 80] Kumar Kartikeya Dwivedi
   5 ( -4) [35] Alexei Starovoitov      5 (***) [ 50] Anton Protopopov   
   6 ( -3) [32] Jakub Kicinski          6 (***) [ 42] Björn Töpel        
   7 ( -3) [27] Tejun Heo               7 (***) [ 36] Chris Mason        

Company rankings
----------------

Top reviewers (cs):                  Top reviewers (msg):                
   1 ( +1) [30] Anthropic               1 ( +1) [51] Anthropic           
   2 ( -1) [14] Meta                    2 ( -1) [32] Meta                
   3 ( +2) [ 8] Google                  3 ( +1) [17] Google              
   4 ( +2) [ 6] Intel                   4 ( +2) [17] Intel               
   5 ( -2) [ 5] RedHat                  5 ( -2) [ 9] RedHat              
   6 ( -2) [ 3] Isovalent               6 ( -1) [ 6] Isovalent           
   7 ( +2) [ 2] nVidia                  7 (***) [ 5] Amutable            

Top authors (cs):                    Top authors (msg):                  
   1 (   ) [10] Meta                    1 ( +1) [105] Anthropic          
   2 (   ) [ 8] Anthropic               2 ( -1) [ 96] Meta               
   3 ( +1) [ 4] Google                  3 ( +2) [ 49] Google             
   4 ( -1) [ 4] Isovalent               4 (   ) [ 47] Isovalent          
   5 ( +3) [ 3] Kylin Software          5 ( +1) [ 44] Microsoft          
   6 ( -1) [ 2] Shopee                  6 ( +6) [ 37] Intel              
   7 (+22) [ 2] Intel                   7 ( +2) [ 20] RedHat             

Top scores (positive):               Top scores (negative):              
   1 (   ) [28] Anthropic               1 (   ) [158] Meta               
   2 ( +5) [27] SUSE                    2 ( +4) [146] Microsoft          
   3 (   ) [22] Hedgehog                3 ( +4) [143] Isovalent          
   4 (   ) [22] nVidia                  4 (   ) [ 71] Google             
   5 ( +4) [15] Aculab                  5 (+12) [ 49] Huawei             
   6 (   ) [15] Linux Foundation        6 (***) [ 40] Intel              
   7 (***) [14] Unknown                 7 (+27) [ 39] CloudFlare         
