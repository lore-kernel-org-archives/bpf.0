Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.115
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080708;
	b=uUGdy0d3ONy6l7w/vTlrE2N4y/rE0PowbUdsBYCb5RLnjT+NJU+mzHVzeXMWOV0ngeLf
	 4weKL801lx2eCVhcEh129tYOaKAGksGyRxmqAWpWbgQmvLzl1tkBWjMFqNc+ORQFeQ4YN
	 BuyojiXqiRS/0wZESVi+l4QU3BXJYhyGrVtt9iSC8RGogHZIsJxlKbfLkxkO09CnJzngA
	 xi/wF7DJNlmbYygDeOgeClntYzXQA/RzOE7oqO/u2Er0voVsX8DggFSejhMcoqUDf/Yir
	 RDTIf/IqKh3f2cYTqyKIjUcQPOeXX71xO6ZL+ZwgsBMVjENpC5eiDCypR9l+UMHPZaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080708;
	h=DMARC-Filter:DKIM-Signature:Content-Transfer-Encoding:Cc:
	 X-Lms-Return-Path:Message-Id:Mime-Version:In-Reply-To:References:
	 X-Original-From:To:Date:Content-Type:User-Agent:From:Subject;
	bh=eG7hUR642sywN3EMgeyWVvg/lWh2tV77NwrobyY3EZA=;
	b=GZb6dsE1T8olCgcIX0bWcVr2jDWcE8zjS70CyXCAxQhLTImtVH1juQBdde8GaHvCEpyL
	 xnNtyAGrThT/KLRzm92lHMifKgxyStP7t5OKKjOOqP3Eu0mrZUbVQHGwPj1C25s0g4nbQ
	 v10H2Vrjvc/HuYUOhHzPUERviZMhUiQuh3qk53tjzrajhX1i5pshMc5oW64Vdc9/6kZaI
	 mtqKwn9m5jHWPuH5zs98WvSuAko5s1sZ+hcYiKQEhvWU2RDfTbFptH8pK3JCxKGA1P0e4
	 6SwSsPboTf3v7TV2fFhX9P/FgqnVcSaMdD/27eS9R4SxtHDRDxGqy9f/yJ+rmsge96Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOiESyCR;
	arc=none smtp.remote-ip=209.127.230.115
Received: from va-1-115.ptr.blmpb.com (va-1-115.ptr.blmpb.com [209.127.230.115])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5FD2606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 02:51:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5FD2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=AOiESyCR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1798080697; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=eG7hUR642sywN3EMgeyWVvg/lWh2tV77NwrobyY3EZA=;
 b=AOiESyCR0kV8DK9exAkEnWEdCHhHnwpg8kCdOBAXL8uwUTjfPx3ioS1HKJcruUovbDL4pI
 KzjPEJgIsFTsFsw0bYZvDfs96zf9oQ6pW8z995gEmuuxmrYmRAfOZl4k1Iu1Zy676Pu84m
 9DkfFtDcISMrbFX0K62dIX6tPAkVISQQiisWaZVWv603Vusq+rQYWBtzGLV9T0l1eM2hYN
 ewBwqKyIcvjhZfUrDJLSriwBL3opXck0vSwWCZTC1TsMEG6iXsghhWaA0zXfO/8C3R/vuN
 1IpLjMjJoBYNQT3knzuNzDGFN5SUC+aqOV6oa36RuyhUeP1dwF0Cz2MrS7QxyQ==
Content-Transfer-Encoding: 7bit
Cc: <hannes@cmpxchg.org>, <mkoutny@suse.com>, <shakeel.butt@linux.dev>, 
	<jp.kobryn@linux.dev>, <yosry@kernel.org>, <ast@kernel.org>, 
	<cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
X-Lms-Return-Path: <lba+26b2c88b7+ab55f2+vger.kernel.org+zhouchuyi@bytedance.com>
Message-Id: <e22b2ebc-1a89-44d1-b8fc-812e0116540c@bytedance.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <1ee10ffcb2f2942f22b0e1850b1a7338@kernel.org>
References: <20261223165031.435143-1-zhouchuyi@bytedance.com> <20261223165031.435143-4-zhouchuyi@bytedance.com> <1ee10ffcb2f2942f22b0e1850b1a7338@kernel.org>
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>
To: "Tejun Heo" <tj@kernel.org>
Date: Thu, 24 Dec 2026 10:51:17 +0800
Content-Type: text/plain; charset=UTF-8
User-Agent: Mozilla Thunderbird
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [PATCH v3 3/5] cgroup/rstat: Make the flush list per-CPU

Hi Tejun,

On 2026-12-24 7:35 a.m., Tejun Heo wrote:
> Hello, Chuyi.
> 
> On Thu, Dec 24, 2026 at 12:50:29AM +0800, Chuyi Zhou wrote:
> ...
>> +	union {
>> +		struct cgroup_subsys_state **updated_pprev;	/* back link for O(1) unlink */
>> +		struct cgroup_subsys_state *flush_next;
>> +	};
> 
> Can you make ->flush_next a separate field instead? Sharing the storage with
> ->updated_pprev is too error-prone.
> 


OK. My earlier measurements showed that the memory overhead of
the extra pointer was small. Keeping the two fields separate should
make the code easier to maintain.

I'll drop the union in v4.

Thanks.

> Thanks.
> 
> --
> tejun
