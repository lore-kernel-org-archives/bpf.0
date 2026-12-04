Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361743;
	b=qdL6piFE4EAxid395ufb3mX3PQUhu6w9GijKyNc8Qkgzg+W4aL5uswxztiycgI+g1r2X
	 XiICI3dOGpToX1MiEUjhjf2zxinT3QYueLtPTL2ZkIkLkGzg7oy54WVswiMOLTjbcIjs+
	 BxOPdpUdNnaqycVYaDZ9lxCeAdSjdriVcbihTwgx5THalv8TwrWqOWFqci7skav5sN4A4
	 rrwea5XXpwr4PvPzsC5EoplqZ5YXpLgUzfZgp3brWDbd2F99sl1OlR3/X8HQL0W+AtxvO
	 SFwseQP6nqH9hyNiBdJl5SdvhMNfFkSTLittkWsTTklSqhIe34KgXsjk3p6liyeAD7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361743;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
	b=smZh6bmZLo5rzKpJr4DT14KWpS9L0ZFrm4TQyPaK1+OiXF5T60YoPh0PiIZ7oGZYfFEU
	 umiSrkGvQJPv3N/MbMGit25CYaAxLKrhTrwidfrL6ScEJ/BbcDZW6GtJNNMp3uaJRcnqO
	 lvgoeT1RfBfkZS7pklktVjvYJ/r4PWqrDTM3zvXxjLDOrDIRtdfKXWfQ+DvZ3d3pFn0RI
	 Iv/SJ7dYbh2V/yK0lUI68Q6HdyPmlSkz6z5VGE7TG+57VCirdESwWh3cutY4Vtv2IXyht
	 1IuCufJhiBHTJsTOvNXhVXpP028FiEItf0+QVSruVVruLCrDK8evHIURaVikC/4vTBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25260606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 05:22:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25260606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eYGwd3bo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so759470eec.1
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 21:22:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796361742; x=1796966542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=eYGwd3boeEX1HJfWBr19M+AsrIpYnaj2GENKJP4a/iX6OK/PyZgP3J8p5KDwOWKDAH
         B0HV/Ju9g2O5tNTw4lz5e2ox7FOASn7y7OLbj1ZwLBssQiNiRVZwHriYLmJgAwKuNLTy
         c7FTQfKapmbiMv42XlPMIvrWASQMAIzgp4rcgq/IS11kdBnkxapITuy8gGXRq+UKIRQU
         2AoxRCtLWKW2tcoIsRKSI6DgqhWTPOfwIUGvvWj9kmZxdZ398BAUcvSnZN6km9w7au5K
         VC/1ccpRqkjVO4ojolWELCj+e9W7xXwoWMQvrs1crHuaw68mFEVzvMdYlwKDpGij2KTs
         F94w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796361742; x=1796966542;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0CO3Dl5sxcbiotHx5J6NO8fht7tRlrlo48L/GubLwgw=;
        b=pu6WIfiQhVP4pCPARs7MzVqKRRMxc15PE+VK2fnF108erLXCStnINXYB1H8xnyXr0/
         mH3xffkAiN4XcJOhe97VWvxd6gNMXJTtUEyXvwrzir0XDfuIJJiIUifaSoPY874KAoKm
         3FQ2/b/6X5/sYvxsLZXZ/Gb7ywraAxSyWVHetYhEmv/vhoTFDNxuvdgjzjJSf16GaPaE
         4Hxue7mmQo4114S6Cf4Vv3VmdDJQaEASeOQ+mSmBBEzY7l2vsEiCf2SaXPPb9dyklsjL
         oN88rgjsba0CUnb5BT3cSxAU7O0ah/WtOD3/Fu2cDdILaXgaN2K4uFlpJmEYOQH2dOAd
         u7IQ==
X-Forwarded-Encrypted: i=1; AL+hErFQTOYS565FHyxl50XQX3CPRColMtoh8yMZgGOPsELlyhw8QEP0TArOwQ3z8u+61jPT3R4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Rju1R6ceNhwgGfd+V+hZnNaQKx4F1EuylqJjddqIyJfOm8IzU
	8p/gna3LM9rywpCMLdZ54eMy+lgLJ3bFNYkpX8TuDeEQKRc3kAwRsO1L
X-Gm-Gg: AZFdTZdCNR0TimwUu9flRT2LL4ZoVLcWg6TNZ4eVGvsWVblKQRFyGK3ZQPg9+BZcGuV
	dPnPLVmY1WCXSNKfTrK0EdSgruZcxejdFIeMykJGPiC9Vm6U+nM4DexZDWZM2TT2mSFozaJftlR
	alh9DINzAm6W57ZDLsjMrAl3GWHIdOz79fg9E0z1DOGVbkRuDjP57kImKp9qRJ3pSIJClfiLnZ6
	de4aGnVz9088XCkU33fwuGwEP7pYG64ZT87kBOxGFWTy000ldkbrpuHx773gv5no9tJQ3xSQXIV
	ucGfpoAkvQmqVAQSEKOQwP8CIly381FJ4CZKPFiO2wCL5LR3s+fEXooGzU1WFvt0DTv1I9cjttx
	ZkiYeY2nP0El2QfU2LFX1tQzZBVkQEIClTr1DdRN0kZ1pWQ3isg4jXg9bDRInlrWUEwAZQmFCj2
	YSsTOCyXeS2pCQYKXN2uHLY3gDde3ijDvgxs6ag+kA90m/u7MGC/7VVaYp/A0vcrl9TrkE6Vyos
	+Zi5YNzjRz9gZ2h+0uY5Rgu6oWnDasxdUJ//mELNCjgYnl8vzPKNHtdKZ4JprC1MLqanVuzGjRg
	lBzcUDUnQYhpmdxyUAp67BxTbG+Np7UaGT/B2Whz6dXh3T36/78rIWqPBkfzpg5aZQ==
X-Received: by 2002:a05:7300:339c:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3875201916dmr1150953eec.4.1796361741997;
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
Received: from 6610b1a2ef46 ([203.116.140.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38751f0f658sm3933330eec.0.2026.12.03.21.22.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 21:22:21 -0800 (PST)
From: Hang Zhengyang <hang.zhengyang1010@gmail.com>
To: Tejun Heo <tj@kernel.org>,
	Andrea Righi <arighi@nvidia.com>
Cc: David Vernet <void@manifault.com>,
	Changwoo Min <changwoo@igalia.com>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Shuah Khan <shuah@kernel.org>,
	Kuba Piecuch <jpiecuch@google.com>,
	Jonathan Bastari Thamrin <thamrinjonathan@gmail.com>,
	Hui Su <sh_def@163.com>,
	sched-ext@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH sched_ext/for-7.5 0/2] sched_ext: idle: Don't stack a sync wakee behind a higher-class task
Date: Fri,  4 Dec 2026 05:22:13 +0000
Message-ID: <20261204052213.239229-1-hang.zhengyang1010@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
References: <20261120-scx-fix75-v1-0-254f782ff9b0@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Tejun, Andrea,

Gentle ping on this series. It still applies to sched_ext/for-next
(05fb9c3599fa).

Happy to resend or change the approach if you prefer.

Thanks,
Hang
