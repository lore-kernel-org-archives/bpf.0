Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.230.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908772;
	b=mEmhRVGtHShUuaRE8I8lB71+BmfKBl6snvX8CUQyONCbKWOydaeAHjkSZfyG7vOIsc+N
	 F/SUlxj/5St8cQvzdyKUkrzg3TOtrAiSI9H2rgKuSOdr16wG5uxhgRG3LtW83VWf1XT0F
	 VPiHCy9rNaknCir5tJkzZfzK/0RKATsqJVGPQ6KAXD4zjQUjGukkJThiVza2j0IICZ4MZ
	 dTLRwFrZ/3toD8S7xo59u1Y7P3zf9Jv08X58Fx0/oUsKhsqPABNmwWjGKspeiM+ixh6Y6
	 wd5sTscsnn0uj/MYBMhxdyrsBHv0Dyw34k1zUhEogEnNUsVZEemTS5a6ODbnNG4qbvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908772;
	h=DMARC-Filter:DKIM-Signature:To:References:In-Reply-To:User-Agent:
	 From:Subject:Date:Message-Id:Cc:Content-Type:X-Lms-Return-Path:
	 Content-Transfer-Encoding:Mime-Version:X-Original-From;
	bh=wVPpyjMrvlXQ1lhSt7TSVWVZB+++VXilgH5M81mHEG0=;
	b=Ywsf+hN0um1CzEelxdvGpcmv2rIeJm656LbCBJfhqDClIJ/hmC3giUjT9AdtVqKyke1h
	 /38GoEo2u9sNT9jDSPHsZnk4U1pAz9WQdyfJFgDiMZhcrjR1wKLZLDOvd0YEKxvIbDFbo
	 pGGNJZllSGuAXWF17M5/9M6687a0zBGrA6C5N7AZIqG/G7Qx4F5wLWxUtZ9CtxqyoXsI4
	 MbE/M+2q1mC0hz1juCQP4xPSvg4RymwJ60GLhopbNa2Lp3xtK5xKwDrpO2/J2osMrSlRz
	 +xPiW1P2VmI6OkugZ07Nt5QV9QJBxhy4LrCFR2JIliv1uNDAsv9z/O261vHXDP3Xt9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J2g4wYvg;
	arc=none smtp.remote-ip=209.127.230.112
Received: from va-1-112.ptr.blmpb.com (va-1-112.ptr.blmpb.com [209.127.230.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395E660A381E
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 03:06:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395E660A381E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=2212171451 header.b=J2g4wYvg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=2212171451; d=bytedance.com; t=1797908766; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=wVPpyjMrvlXQ1lhSt7TSVWVZB+++VXilgH5M81mHEG0=;
 b=J2g4wYvg9TqPzGOX3K1BRkVHVS3/QShHx4detRWayu0JklKnENJ4ROrK9UijVaP/PuReW0
 On7SdqQ+fUXQJeNt3HZXp19ZyDQLL/QwpTLuXYRv7SlVz1tB8x6yL8bw2zWsyLvxhrMm32
 IHLE9uoluQJNmYotorhJsPIK+OMXcqBoJMBJnxl7fHqjx19bUsN0DOHZPehLqx9a3vWjfS
 vcfwiqGU7FHYNgq8OCpHWE88n+5XuXgxMRC1RaRfchhm7+LM3IaG2Cy5PnxfvQA4dEDny1
 LpDRN/uTZ+hb2eA8lbiBMdgRRcMytw4Mc9Zp8E+IlvwYc5PrzyOyZAwlXQ+zhA==
To: "Tejun Heo" <tj@kernel.org>
References: <cover.1797845576.git.zhouchuyi@bytedance.com> <5fc71abbaadc8b6ce55d28d444d7b486d80856c4.1797845576.git.zhouchuyi@bytedance.com> <b8f545a958a03f5527d5d096c01beec0@kernel.org>
In-Reply-To: <b8f545a958a03f5527d5d096c01beec0@kernel.org>
User-Agent: Mozilla Thunderbird
From: "Chuyi Zhou" <zhouchuyi@bytedance.com>
Subject: Re: [RFC PATCH v2 1/4] cgroup/rstat: Skip CPUs with no pending updates in css_rstat_flush()
Date: Tue, 22 Dec 2026 11:05:45 +0800
Message-Id: <382a44d0-4f6d-4cd0-b0fe-34c75abd2d5f@bytedance.com>
Cc: <hannes@cmpxchg.org>, <mkoutny@suse.com>, <shakeel.butt@linux.dev>, 
	<jp.kobryn@linux.dev>, <yosry@kernel.org>, <ast@kernel.org>, 
	<cgroups@vger.kernel.org>, <bpf@vger.kernel.org>
Content-Type: text/plain; charset=UTF-8
X-Lms-Return-Path: <lba+26b29e91c+f5d24f+vger.kernel.org+zhouchuyi@bytedance.com>
Content-Transfer-Encoding: 7bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Original-From: Chuyi Zhou <zhouchuyi@bytedance.com>

On 2026-12-22 3:20 a.m., Tejun Heo wrote:
> Hello, Chuyi.
> 
> On Mon, Dec 21, 2026 at 05:46:04PM +0800, Chuyi Zhou wrote:
>> @@ -892,7 +892,7 @@ struct cgroup_subsys {
>>   	unsigned int depends_on;
>>
>>   	spinlock_t rstat_ss_lock;
>> -	struct llist_head __percpu *lhead; /* lockless update list head */
>> +	struct rstat_backlog __percpu *rstat_backlog;
> 
> Can you add a forward declaration of struct rstat_backlog at the top of the
> header with the others?
> 
> ...
>> @@ -421,10 +449,15 @@ __bpf_kfunc void css_rstat_flush(struct cgroup_subsys_state *css)
>>
>>   	might_sleep();
>>   	for_each_possible_cpu(cpu) {
>> +		struct rstat_backlog *backlog = ss_backlog_cpu(css->ss, cpu);
>>   		struct cgroup_subsys_state *pos;
>>
>> +		if (css_rstat_can_skip_cpu(backlog, css_rstat_cpu(css, cpu)))
>> +			continue;
> 
> For the css_rstat_exit() case that sashiko pointed out, can you make the
> exit path always take the lock instead of going through the lockless skip?
> 
> Generally, this looks like a good direction to me.
> 
> Thanks.
> 

Hi Tejun,

Sure, I'll make both changes and send out v3 after a bit more testing.

Thanks for the feedback!
