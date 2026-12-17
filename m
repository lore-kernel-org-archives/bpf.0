Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533790;
	b=Kq/tv5UjHt3vnIojx0F2x2Ez8VPaLRlz8H71Jf3Ur0IhkXSHInUnq5sN6WzxsRxWqS7z
	 XOvL7OsYzYCikBLFmJrwQzYRk10cOHV3K0CBF6iWn9gn12ATou9kkDt5w2EVaKhybHv6u
	 jryOc4NvNt8o3maqdnGRSwYXYM9uBHFpqfGXpTVEIwB9ZCtg4U6l6X2dCSk5t4JzkyH3o
	 hvLsF/+/usOksPb7/OSqlX1To3k+9+TwUNpGwsAOj1KUdxnf/7+uYrsm2/ZYtTUJhUh2H
	 18pyI6cXAtLCJFHjNv4H/JIk2YqGFJ0OTUYF/mFlX89Kcd5f7lfGulB8yxX+2YTm5Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533790;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
	b=P0aizDLtjO0t0ew6SwU927W8zh2E8brKhrfuNW1K41xkDPO8mhohA8Ivi2a/Czu9SXDe
	 6FdmhVHw4ZfMlwHsPkXg+NygS7AdVGTUlMmh+J9jUz6wf2iz9uXjIvwwD93PTzuEl7uTl
	 PpfXqsGUXEjaGl0yG54GCmUhXMBd3ZNx+iziud0a5X+DUDM3LYnJuRAurWLyc+uTvOwyN
	 cnfEipT3AIJTRXlH52Ec+g1olQOdHffKy6PFUMMTI2SEsFKt6zt3hh80ZP2IY1klr/WaP
	 B/13A6tAkA2FyTffyUVee7bBJaNM+catxv1hPyZJ+yMdalY18kIKOtel1JEZVKU+VUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A984F606A33D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 18:56:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A984F606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y75OZ+wk
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c344258d79so1547936e87.0
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:56:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533788; x=1798138588; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=Y75OZ+wkc/eItbIFlX2clpLLzSimgs8jYfQxNHuk7JVTxThqdQMTJt1haJCAJaTShj
         1I2iTIqUnAVQqHMPXs0Eh9yOggkJd5ceIAw0ngCEo0CqLy1b5wXspUzzM7+HDBYoAJKq
         rWasSnzUmGPL7BpX9tyYWT/QerQ8k7c8LN2EuWuKv2CqvDubQjTrtq3gDyWJ3iO1PfGK
         1R4sCpSsScoXuYJxLlWpidBarKJ/NaGUju1VvZkrfQQOu2OUAxbdOe9y11S33oNoLSZc
         Il463bKvX7adqFm8kM1htSybF9pzo/Z8PZWVh3tGTqNmerFtanFJHDgmboPtwX+TXqSZ
         4RTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533788; x=1798138588;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VsuzPmSGrjlphD2vohKvTh+7KuU2sc9hmnwRDyNrFGM=;
        b=2d26uR/12BTODszIqPprkm8arPhgXqfGwpQrY8BENInfS9RsgzxXJhOXewSEeytXtM
         rKzz/WhgrKDRc+e3BaTBHH1xZIBl8xD9Ny966YuzwE2QsFLdfFYRXHoAj1Aat6SjTZ89
         4Y35eWPdgLGYYVzuuI+FaLvVVxhJwpJnuWklZOI8H2jiZSG9qTBgQodto/0E57zXtuAd
         mcYyM1czCFZtyrOgoOuANqIwyNCXAvR66GOkwQHdam1tSzbGkff7y82I2rYA0CaaP8UK
         mRMAj/yd5HwcHFzhom4jEDuu8Mgd6hb24/y2zaV5kaUhU0GZ6vTui1ScZ9aRfpHeZNtj
         mRsw==
X-Forwarded-Encrypted: i=1; AL+hErGM7nx875nqJwjp0dZIhNWbZ1l+6rE9ESxizSSNfO5wXAYipf2eEy8CnfDWdOSvVLrGefA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOtsjN2w1oCe+28qaNtBiNB79VjSmB2BJgosXbsLCdMcA3P/yF
	ZkGkQITAc3HMF10pRnBBRClawKiU9dIPxk7NE7712NOB1OwR/oKiDK9F
X-Gm-Gg: AZFdTZfX6kzAomGsoYPgO4CwYdYSWUb92unxBfIOiotEKq+6SqyHmFBPTKo9izW0dFD
	zVmLRaCM+Utt9e7BJb05sP/KhCM0ICK1gB14mUwkDAMWP7yNRS+cWB2kjBIdbLv/xvSnkYxbbpY
	9BuKkHuSVEKTUJTH93ONNwqvpUZb3Ta2mkkMxS/JmuvHl753zLglZKg+S+cu7wbS+q39Br63paQ
	kiyx1/gww1/ZEWAlDNNXYmX6+HF4hN22mluMs4SipEbeOm2XCL0UAdq+/M4ZT3hu7YH7JL+aKNl
	LbrtR76GbdPxrJqHsL3/LKPaHKb5OSxCkcD6DttohOtDctrYml8/ntEORBOFSHlZ9QS+EJ0fw2F
	hENgctQTIwZxfa+Ic5EPH0n9po2OSoVXegR7mstaXdvoyND+gKxeyByzLgElc/ojkBqCrHbjiEe
	69ByUlDoVVPLSw4j1JDAI2SGKk0WwEQ6BS/9n+0D+6vm66XE2k0rSU9bExBOofx6aXoBXQp5AIQ
	PR/YFl+YhvUQQ5dvoZQnICg0h95W+ZsszSd24sx+Q0B9axhBjTVt50p8pRfBirewYPDLmmvSMYy
	2AlYTlc6HFOU8PI1AcWlGkjt2bX1rmCTqYwsL2bWG26/4AsFbE3f6XufU93sexQhTVd1CVmtPpZ
	x88EJOi5VEoYL3izyXMmJOXZosGsbdL6A7l5JXUj1NME=
X-Received: by 2002:a05:6512:686:b0:5c3:a802:4064 with SMTP id 2adb3069b0e04-5c555500034mr1052826e87.2.1797533787574;
        Thu, 17 Dec 2026 10:56:27 -0800 (PST)
Received: from localhost.localdomain (nat-239-161.ksat.no. [192.146.239.161])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040c6a3sm1910378e87.54.2026.12.17.10.56.24
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 17 Dec 2026 10:56:26 -0800 (PST)
From: Odin Bjerke <od.bjerke@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Odin Bjerke <od.bjerke@gmail.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jiri Olsa <jolsa@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	KP Singh <kpsingh@kernel.org>,
	Matt Bobrowski <matt@bobrowski.net>,
	Shuah Khan <shuah@kernel.org>,
	KaFai Wan <kafai.wan@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/4] bpf: Fix uprobe_multi pid filter once the thread group leader exits
Date: Thu, 17 Dec 2026 19:56:22 +0100
Message-ID: <20261217185623.68554-1-od.bjerke@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-274351@kernel.org>
References: <20261217015555.30191-1-od.bjerke@gmail.com> <20261217015555.30191-2-od.bjerke@gmail.com> <sashiko-outbox-274351@kernel.org>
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

On Thu, 17 Dec 2026 02:09:19 +0000, sashiko-bot@kernel.org wrote:
[ ... ]
>> +	rcu_read_lock();
>> +	for_each_thread(uprobe->link->task, t) {
>> +		struct mm_struct *t_mm = READ_ONCE(t->mm);
>> +
>> +		if (t_mm) {
>> +			ret = t_mm == mm;
>> +			break;
>> +		}
>> +	}
>> +	rcu_read_unlock();
>
> [Severity: Medium]
> Can this for_each_thread() scan turn uprobe_multi_link_filter() into an O(N)
> walk under global uprobe locks?
>
> Ptraced sub-threads do not autoreap in exit_notify(), so they stay on
> signal->thread_head as zombies with a NULL mm ahead of newer live threads
> appended by copy_process().  Once the leader exits, every call to
> uprobe_multi_link_filter() traverses all of those leading zombie threads.
>
> If a privileged tracer attaches a large pid-filtered uprobe_multi link to an
> unprivileged process on a shared library, that user can ptrace their own
> process, accumulate unreaped zombie threads up to RLIMIT_NPROC, and
> repeatedly mmap() the library.
>
> uprobe_mmap() calls filter_chain() for every uprobe on the inode under the
> global uprobes_mmap_hash(inode) mutex without calling cond_resched().  This
> turns each mmap() into an O(K * N) pointer chase that stalls mmap() and
> execve() on that library or hash-colliding inodes system-wide.

Without this patch, any user who can read a probed file can already
make a waiter wait for K * N steps, with N processes mapping it in a
loop, each holding the mutex for K. That takes no pid filter, ptrace
or exited leader, and without a filter each step is a breakpoint install,
which costs more than a filter call.

This patch makes that worse. The N zombies slow every mapping of the
library, by any process, not only the user's own: each holds the mutex
for K * N steps rather than K. M processes mapping it in a loop then
make each waiter wait for about M * K * N steps. Zombies count against
RLIMIT_NPROC until they're reaped, so a user limited to R tasks can make
others wait on the order of K * R^2 steps, rather than K * R. Not good.

I don't think v2 can go in as is; fixing this will take a v3.

Thanks,
Odin
