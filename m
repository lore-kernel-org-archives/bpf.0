Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797560816;
	b=IXkbCkJAc3+PxaU509kbfGv543RCYaXxnXQT3BKzgvBAqJ5nknDD4LiBKKYid4BVFlm9
	 YmsM7eE2Cao8VAr40UY63ArPtXOGESPPzqxfRhOlvT4LmiJBjD31mAZcsvF8XrfwflIGQ
	 odMEsbNprHy8QttneGV6AA2gApZxHqHPK5OyQ0t59+fxR6rr2ZddwyVsS4BaHGPyTljYQ
	 yHlmLzZ3ZLqkqzFeb1/8afr0H0ASUNdf4uZCZ0Knlqahcf1qVSeBPHpVivGS3y5aseyed
	 kLzypcsMYAsXxvoF/9EklAdF/xIcKeQxX0Ih+bb9LaBod6rPOU/UHoYsRDlzzzfSGaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797560816;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=gLPFbrgg6s/tZLmIV0AEupo6NvHOgB1RYzdRBNO+4lI=;
	b=1ZF05a9zW+lZz/TNErooloazFglJ4Qt1Scdb6vagixs+wv6ds19249v099UfCa/PenDO
	 mjhgM6QKQlRfkJ0Ld9+EsDtaXyL0yjO1Oiba1l8YhyUpHkNYlNQ8x5AWaKUnqVDBHkzqa
	 mBf2eivlkYh5YpxEmVSNbmSFh0OpIgy/trrYB+RgtQ8+9/t4X9C4KyA/KCwmOKYAG5b5D
	 YIj2e78qLxccd5jXHEkpNKTceASpkcqK82HFT9w+EW345uQAKTq09NZBxquUNxCAhlFKS
	 F+KYB5d3mqLQfT2hne825dQGa4aVMfrGXUXbx4OkCHHC0gV5cmpnnq8ps38aKieSqsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GrxzbNM3;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF3C606A31D
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 02:26:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GrxzbNM3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797560816; x=1829096816;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=gLPFbrgg6s/tZLmIV0AEupo6NvHOgB1RYzdRBNO+4lI=;
  b=GrxzbNM3yrJBKh6RYrYiohUtz1CdkPL0fThhzA+bJUhqE8JS3eCzb7oU
   Snk+h/DaEi+tcxChMfEfL2Zfq7McbPTsl292PqhM8LxcbJ+T2dNSsKfhp
   EbmTXSJVjy7xc00UJQAvjDTOkfBWbpAqoRQWh7siwADPzYK+a8REbotma
   p1S3Tx5yGr1WIGqd1kT0paFDoVt3AS9qSgJVKxVIU7YuW2inzM+Dfl8ma
   6+7v4bUELBJo2fTXw32l+yekUcbIAHWME/ZUwhTdeP64R5Unoytw9rwCm
   eC6B/nAho7RQ9j8La659ti/D2rRKPp+92TqZKThfpVI6HzyjNkEXQS14I
   g==;
X-CSE-ConnectionGUID: lGd0sacORSGI3mmekrafjw==
X-CSE-MsgGUID: Jt43S7d1Q/2Qu0xGyaPPbA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6734968"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6734968"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:26:55 -0800
X-CSE-ConnectionGUID: oGmHxALfS3KI/Q41Foj8tQ==
X-CSE-MsgGUID: PsRSxnvgT76W2FxaxcNwXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19507627"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 17 Dec 2026 18:26:50 -0800
Date: Fri, 18 Dec 2026 10:26:46 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Alexei Starovoitov <ast@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, bpf@vger.kernel.org,
	yi1.lai@intel.com
Subject: [linux-next:master] [bpf]  5aea6a7c18:  stress-ng.bpf.ops_per_sec
 39.5% improvement
Message-ID: <20261218094805.372baf97-lkp@intel.com>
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

kernel test robot noticed a 39.5% improvement of stress-ng.bpf.ops_per_sec on:

commit: 5aea6a7c18250f1b9c0cb06abb41e7e1dddcaf1f ("bpf: Make stack liveness faster")
https://git.kernel.org/cgit/linux/kernel/git/next/linux-next.git master

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 256 threads 4 sockets INTEL(R) XEON(R) PLATINUM 8592+ (Emerald Rapids) with 256G memory
parameters:

	nr_threads: 100%
	testtime: 60s
	test: bpf
	cpufreq_governor: performance

Details are as below:
-------------------------------------------------------------------------------------------------->

The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261218/20261218094805.372baf97-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-emr-2sp1/bpf/stress-ng/60s

commit: 
  9c8f16ab14 ("bpf: Look for bpf_clone_redirect() once in check_recursion()")
  5aea6a7c18 ("bpf: Make stack liveness faster")

9c8f16ab14d7f633 5aea6a7c18250f1b9c0cb06abb4 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
     96707           +53.5%     148451        stress-ng.bpf.loaded/verified_BPF_instructions_per_second
   1675339           +39.5%    2337412        stress-ng.bpf.ops
     27941           +39.5%      38981        stress-ng.bpf.ops_per_sec
    129.67           +18.9%     154.17        stress-ng.bpf.unique_BPF_instructions_used
   1883026 ±  2%     +10.3%    2076838        stress-ng.time.involuntary_context_switches
     23729           -10.6%      21204        stress-ng.time.percent_of_cpu_this_job_got
     14257           -10.7%      12738        stress-ng.time.system_time
     27509 ±  8%    +117.5%      59839 ±  3%  stress-ng.time.voluntary_context_switches

Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

