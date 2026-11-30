Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023422;
	b=N1TI4FEbNgEl9/M/RSUL9z59mWbSec0XLvS0ZUa1+cCqD5tehFr3igIiWeuDCa5j1z/7
	 qTTNuYagT0QqzRE2z7D7TANnMpWw/0bYF/5pFo4pq5wRzOEENniFlhBSRKuwdZftFNOn2
	 q0dlqmF+ddc1stCmzxXxQvlrLJuIFigTuu79ZBmhs8RuV7kyc8IoCfcPfzKNxZnEAgi3c
	 PnTttf4Oa6z1mux1KZQV7kZbKysyjFRxuw1mVpOUE5ZpN7sucwfegYTKmw2Grro06yFip
	 5tbjXNNJRKd/eHMEp2OX32U03rg5lHZbQRtWBFrrIlKzQOKTKW6HO/G09eFYtUDuHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023422;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=4lmRTELMlpCy6+ZG9aGwdQz+OGJ2UOvXtN+KxObfFwM=;
	b=agLK+L9K3gNIPanhJxlrOpQPeL8blZGi8gsXwRUKhvUzVZYVI3sDOCITfDVITprB9ZAL
	 zwtFma2b9sNWyD3qBhEI9rmYXn0zNV4GCtCCVS7oAjNtAFCZi6V8gqLvM1TCUKmTyIjZZ
	 3zRm6U09FIobEMlEBnGCTsWyLeQXcO4wwZtkRsaBZorOwsEzj5S7KKFiGznuueTvk+1VW
	 xb6uEfTA6Hfe7oTtMGYuDpiiA2w/l8EqOGEtFmMyWjbntCPhLMWwzlN1z88SLc6GD/N+3
	 u8Gw4anoB9xnDp6BTUrmc8I9eai+esA7YTcue/JMyt8rpQFwhHyohQ2vomycuEG5I2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYPwWbwp;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18F50606A320;
	Mon, 30 Nov 2026 07:23:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18F50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HYPwWbwp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796023422; x=1827559422;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=4lmRTELMlpCy6+ZG9aGwdQz+OGJ2UOvXtN+KxObfFwM=;
  b=HYPwWbwpZK8IhbR+4BR5VUWznd73vtY5zTppJFZpPs+pdxTZv5m1WYyp
   CyuK9Cp4pRPLJ1IyVSvgVBM/ujxNUcupyIwkeXog6A4yXrWjLoHTXvjmt
   MSvqX/udy3LTLChmre0YcUwn8JAxOVvG7tYdl9YJ/BIcpWTXidhQsfSnK
   p7qNQBCFUf/Ugx8TlqRjba7zOKUDwOljiATY1Mg0GkC88BaCwgEpdzeRS
   3TNpGyOg+0dYeuRZiEt61lBX36fDMUCOCqYOFPjiYJAy0fsHfXPjr7Kmx
   NEblwvH5/ukN2foMUEJQGj8bZAFwp+LzI8bQ7TuUPHnoBtP4lqn4OW7Kg
   g==;
X-CSE-ConnectionGUID: Okt48itASjig3522oEqINw==
X-CSE-MsgGUID: iY1W5tGDTja9ktQuRPSsJg==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4746469"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4746469"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:23:41 -0800
X-CSE-ConnectionGUID: /H3fuvB9TyWZ4NweqUYeHg==
X-CSE-MsgGUID: TMI8hmWrR2ibk2EktL1TEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="12765285"
Received: from guptapa-desk.jf.intel.com (HELO desk) ([10.165.239.46])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:23:41 -0800
Date: Sun, 29 Nov 2026 23:23:34 -0800
From: Pawan Gupta <pawan.kumar.gupta@linux.intel.com>
To: Chengfeng Lin <lin2530632123@gmail.com>
Cc: Dave Hansen <dave.hansen@intel.com>, 
	Daniel Borkmann <daniel@iogearbox.net>, x86@kernel.org, bpf@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [linus:master] [x86/bugs] a3af84b0fa:
 stress-ng.seccomp.ops_per_sec 95.7% regression
Message-ID: <nlywljnbg664edkfoju7gfajt5whnord7f7st2rr625gsqy6ap@lxppcspzvjj7>
References: <202608191340.98574fe2-lkp@intel.com>
 <4h7zrdfpu3ailx5ajkyqohmcfuxgrk3tn7i7n3dkp3ksy5xehk@xqg5j6pqzocv>
 <179361623876.3.16264907931792312619.redis-ibpb-report@gmail.com>
 <99b9d530-d962-4739-8f6e-83ee5c0e18a2@intel.com>
 <CANGjgdkmNTRUNebXcUVnmXfx=ofCTmioGw10jZsGfbShG5e1mA@mail.gmail.com>
 <CANGjgdmcVPwq0+1ch6wO4_j4iaiyQEp1p90yYg=i5LMyNS9k9g@mail.gmail.com>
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
In-Reply-To: <CANGjgdmcVPwq0+1ch6wO4_j4iaiyQEp1p90yYg=i5LMyNS9k9g@mail.gmail.com>

On Fri, Nov 13, 2026 at 12:09:28AM +0800, Chengfeng Lin wrote:
> Hi Dave, Pawan,
>
> Following up on the Redis result, libMicro 0.4.3 [1] provides a smaller
> reproducer: single-threaded loopback TCP. In an unmodified
> parent / a3af84b0fa00 / parent comparison, native time/op increased
> 29.84% for 1 byte and 28.76% for 4 KiB. Each condition had nine
> unprofiled runs per boot; the TCP baselines differed by less than 0.10%.
> The pipe control was essentially unchanged.

Thanks for the smaller reproducer, it was helpful in narrowing it down to a
TA-RET mitigation in microcode for CVE-2023-38575 (INTEL-SA-00982) [1].
This microcode mitigation may disable alternate predictions for RET after
IBPB is invoked.

On server parts there is a knob available to keep RET alternate predictions
enabled. On supported CPUs this can be done by setting bit 0 of
IA32_PBOPT_OPT_CTRL as described in [2]. Also, these alternate predictions
are re-enabled after the core enters C6 state (even on CPUs that don't
support the knob).

I have shared your report with HW folks, and hopefully in near future we
will have a microcode update that avoids disabling RET alternate
predictions.

Thanks,
Pawan

[1] Intel® Processor Return Predictions Advisory
    https://www.intel.com/content/www/us/en/security-center/advisory/intel-sa-00982.html
[2] CPUID Enumeration and Architectural MSRs
    https://www.intel.com/content/www/us/en/developer/articles/technical/software-security-guidance/technical-documentation/cpuid-enumeration-and-architectural-msrs.html
