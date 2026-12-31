Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798685851;
	b=bKBAYPrlH22HEw4BzUOonteLJhwCL3gk4JwZ8Hlx45UWjlXa/FUfP4/OznkpFlAJa57M
	 QQS8xSImbq7kwYeoUqHQzDXZPhVh71hZzeaXB1ZR3hQtcuPm4RjNkLfFUbBhiMjIxy3h8
	 wR/f6lt+jY/cYA94e1kMUGLIG+PJH/mc6DEZzvZ4g/qiDHKheKZUs+8RzGGdrSzOlxUil
	 vtK41a9DQ4GeCZLP6b62rxqXJUZcXdzzyHCooFyD+x9SUGyiqPBVQlbp9KNpsG3823wPZ
	 n+wY0ZFoynQRlaJIGhUZ9hUvdrQ2uAkPHa8gQDQMVmH2a00OY8ZS2g9vBFD1jfz5kow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798685851;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=KG0VDRPSEvleD+08ItCM541txMC+37PSec2hBq68Ubk=;
	b=JQsNypcmjT0V/ezKJqGcAog3JGpF649x96rq9mFmEpe5ogU6mpfdKsQCEPREpdh4R9qa
	 zsXeHZcEeaW9XTvkuWu02KZ0DR5FmKr/OO7qN+e6glmTaMcUnNtVOwud6xIEyg9Vypcva
	 9HPfFY0LrfzE0ZeYDsa3oGz2oehsOT6PfsYdOPZHy73ThOLtfHmZ3b25wnsfNe/f2tKOd
	 oT4GQidexalGu1/zq29H9QFv82rbLWz74IWGGSiw3T2S5fQVbyeS89d7EBPWBql8KEXRJ
	 goROKhuUceBTp1grpwRVmuGUG+ehkAx/Q4PTaVsOm1/Gfw12/PTnZZR4M30kEU17nWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlhOSYvT;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E386F606A683;
	Thu, 31 Dec 2026 02:57:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E386F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NlhOSYvT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798685851; x=1830221851;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=TfrJvMTL04RJ4H8QHHPnC9wwPpf90h569adqFZJeTDM=;
  b=NlhOSYvTlPyi3eVaSjhdEbd5ao0zz6t/eMR1hkKFKPyGCpRrrrUPm7bi
   yVKGTnFiRwLQroWo1KAi7h/5uxB9EqNS2enogPXtT4ckozb4PYH6+mOYD
   ck0kyhnsZwZuSKvvWpinmfQsdRBeeORhDmRxBVqHAOTkqajc9ZPuG+KYq
   J+TdKijQME4CGQc8eroD4XAXvGcywy1JZYn42ML/Fnj4aXCEf2mG0IXsz
   8j0lT+uNygDbdQSI8J8xg177Eu1L2yMpBbUcO5pcaidszJMnAZ80xuGny
   8v+6JXRAHPj8XNWmc0igwud3azJ/Zb8+REzTFYrW60dj6NxliSN0z3ZTg
   A==;
X-CSE-ConnectionGUID: x7c9yoijTdqfetdW3cJTBw==
X-CSE-MsgGUID: LwIkJJ/vSLu2mtyz7K9MSg==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="411981"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="411981"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:57:30 -0800
X-CSE-ConnectionGUID: y0oMQroFTf24Uf7+Of2ocw==
X-CSE-MsgGUID: 7GslV5ngRDaAbYpHCPrhRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20675632"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:57:29 -0800
Date: Thu, 31 Dec 2026 10:57:25 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org, yi1.lai@intel.com
Subject: [linus:master] [bpf]  5aea6a7c18:  stress-ng.bpf.ops_per_sec 61.9%
 improvement
Message-ID: <20261231035107.feeb9abb-lkp@intel.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit


Hello,

kernel test robot noticed a 61.9% improvement of stress-ng.bpf.ops_per_sec on:


commit: 5aea6a7c18250f1b9c0cb06abb41e7e1dddcaf1f ("bpf: Make stack liveness faster") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory
parameters:

	nr_threads: 100%
	testtime: 60s
	test: bpf
	cpufreq_governor: performance


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261231/20261231035107.feeb9abb-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-icl-2sp8/bpf/stress-ng/60s

commit: 
  9c8f16ab14 ("bpf: Look for bpf_clone_redirect() once in check_recursion()")
  5aea6a7c18 ("bpf: Make stack liveness faster")

9c8f16ab14d7f633 5aea6a7c18250f1b9c0cb06abb4
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
    106853           +87.6%     200461        stress-ng.bpf.loaded/verified_BPF_instructions_per_second
    449505           +61.9%     727744        stress-ng.bpf.ops
      7491           +61.9%      12129        stress-ng.bpf.ops_per_sec
    131.67           +28.1%     168.67        stress-ng.bpf.unique_BPF_instructions_used
    626747           +26.6%     793301        stress-ng.time.involuntary_context_switches
      3724            -1.7%       3661        stress-ng.time.system_time
    782.00 ± 17%    +118.9%       1711 ± 10%  stress-ng.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


