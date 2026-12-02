Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232541;
	b=BbF9HyLgBoStGb0HhdRzo9RuRRC20e7CRsuYEUJl9SQK3TW2/Ps4NuCjnV91zlKTiv6D
	 jzqTsp3tqTf1eskkSOYzP6xcK282rKyi9fEmXSZ7WmfQ1ntn85NlL7eTHPxWI8wKQHpIx
	 2MWfT0TK3MMEki3763cEkMktD+OZ9wgISk8bOCeiNXTYynwQhJ+Ztpr69PCcZuUpkZOLR
	 p2kl6sgyvYK5P+yJcADfZFVPUEHStW3RtTNWZ/O4VOkltRMbjB0VS0myxUwLnvGOLZMql
	 Y1Yl2HZPgYWcYm70M/TpZ9FXoqcd7EvJQ1glyXXJp6gIQ/EHfrlCgMGZ6EiXBo960LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
	b=a27ac9BrrBPmesR05UE69PcvD8iJ4y/EhBrQVJNn0yGDAHPOeg2FHxvf0F4J0m1Z9HTW
	 OtP75pyAarxbqkY4XqA28aGakQV84nmKxBAUw/hA6IS3DQdGLpctHqdunc23z1E537lR9
	 ufScy8XyW8ltv1jjP7TCEHBLS+TM5qp/UdqOjX81QUHhE/mPU9pJZAOsLFSkXjafO0YA7
	 UA+uvPIjeu0XpDq3lBtVfEz9ZATAdxXzyynvnVNJNbX86teE3szfLNliSOI5U4HvNAblw
	 K6iNKwAaM3jHLuWB6rhWjln+bCLOcAweV8Ym3ghJPr10uNUtrRScU838R2pOcOoPeOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B22B6606A330
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 17:29:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B22B6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZe+Z9Qr
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4b79502c27aso135947955e9.1
        for <bpf@vger.kernel.org>; Wed, 02 Dec 2026 09:29:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796232539; x=1796837339; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=lZe+Z9QrfWMHDz2WR08hVnH7JqNFQBSaVWmKMhfJhsKIklw8TzYpI0MNSM52p2OkGr
         vjUgqybW9YTWiNtb1+K3F1002QiZuNRUrWv/wxwg+0t9D7ojQSgvHrZh8Cz/OVPu6mNf
         QPFM0YhEuHljGo3GOjOKGlTn/r66k61qFDzm75mDOZEUy5MX8xbHxHM71NEpBbM6jbv8
         Vn73VUrG4mh0khOSqTSFyArRDrrncN8vPBJRqV5w53eB2ME0dL/xUbDlyMpDyLdGajcS
         FBNUghLtxXCIgyPBlSFzPBsqmLpBZyyxl2HuZrrM6+H715WH3OP6M6RS02YJE52LMH2h
         jZXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796232539; x=1796837339;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yZSoTVHN/Pi1Ab+vqq+A8ChSxn9Jqwmgx3qN8Pp8pZM=;
        b=u8uAV8+/pS+dwbgfgGU0/rH1j+dvv2xTN8O6gLh8aKtjF1fCScpPf8ViTHCHlIPVFz
         Rd9azwxOU49k5adNzH5TSDzMf2ZO88nOw1v5gEPkcWcwymHNuwjl1wAwVM2uPOdQkkYA
         4G8DIa3c2VPb107QDjKKcsPYhee2GSIcstLoXroliGwsHheXVTgt07NeCgviXyP0n+hq
         OJIJncA8p5sW81ft77fvIVjcFKtG16W2v0IKw4/B24v02j86k3yqrH3O+v+ufXU/a66b
         67pSoMLhXTIBhzSSYtU5ZjQdoPuqDyx8zaVTVONeX4v/boB+qqbQ0mclzG0HWiypdYh4
         aUUQ==
X-Forwarded-Encrypted: i=1; AL+hErHS8kbIvaoYNyJFsNQhMl0D4Oygriu6bf9YoErG+m/j9k+3qBtJv1rDZD4rC5mEL4cI4vo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/fzaWm9mpYJlN8zZkGLr6i61Fim01VG+7arzdvmk7HBeDMNjuk
	PdsSy/uAYxMBHG4BwC9sIzwclSAW+N79qdRUEBHwV2iXnK2qZcfmgxaP
X-Gm-Gg: AZFdTZeCShyZ03oBw+2gbEug4Xqg/e9eukYQeHH+pP5wk0tYywmcYZRB2ARcYzEd9GA
	D/zXVYiC6vT/tUwmMO/S2LlXexu6KJUD3MjDwa5jkaP7mRgcRtHdIjLB4ydQ+dgvLNK17hhW8A5
	VRq+9DZ7E6oaYBFJl/5u1Whuo4A5cmM4B4dlx/K8fIGsH2aYZo8h36IUMGYbweWzJeVH4geXOlJ
	OwJJpZiaxOtkwZNSC7bHF/6Vb0CAzCpNDjdxMCYPRaU5SjDuC1VkV6E27fwlvU9U6bDFhzsrwQu
	QQAd22QiBr/oVcprmrCTqAKPTpdY+6X2RyVddLc80+cEEA6KvfZl9JkIC88Afvtdv8B2mvJscua
	C/IZMz0dVxORyHyODn9mYwJczP4CRDUTlhNYAUlXosrQ8ZIJvpyGIU1jlw7AjJRBqxluAXeheNG
	9OzhtTIP5/sFbEokEOEFhE/EcYbtQkpU/6SIpP5YsN0KSryVTEPUXox4gHL99AbJK0hoYhrIUSE
	Pq2FxZSupCpHa2BgCTB8SSafYzbgjgOIi7+0t4HGj6t+M1K0rOLW5vLf+BLI5PNDGrGgN3cVFAF
	wXx/eDpmZoAxtsUhMl8AQQm1ZPkA4tZW/gm28LfxNHypjHm0XjMLX5iyPEMb/ktE
X-Received: by 2002:a05:600c:1389:b0:4bb:6519:477e with SMTP id 5b1f17b1804b1-4bb88813b35mr834255755e9.17.1796232538885;
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00a30absm1882605e9.10.2026.12.02.09.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:28:58 -0800 (PST)
Date: Wed, 2 Dec 2026 17:28:52 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: James Houghton <jthoughton@google.com>, Andrew Morton
 <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Arnd
 Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo
 Bonzini <pbonzini@redhat.com>, Jim Mattson <jmattson@google.com>, Jens
 Axboe <axboe@kernel.dk>, David Hildenbrand <david@kernel.org>, Thomas
 Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov
 <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert
 Ou <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh
 Nguyen <dinguyen@kernel.org>, Simon Schuster
 <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>,
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 KP Singh <kpsingh@kernel.org>, Matt Bobrowski <matt@bobrowski.net>, Peter
 Zijlstra <peterz@infradead.org>, Arnaldo Carvalho de Melo
 <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Message-ID: <20261202172852.4b1c5227@pumpkin>
In-Reply-To: <20261202083259.6a20484c@gandalf.local.home>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-8-jthoughton@google.com>
	<20261202083259.6a20484c@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 2 Dec 2026 08:32:59 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Wed,  2 Dec 2026 02:39:14 +0000
> James Houghton <jthoughton@google.com> wrote:
> 
> >  #ifdef CONFIG_ARCH_HAS_NON_OVERLAPPING_ADDRESS_SPACE
> > -		if ((unsigned long)str_val < TASK_SIZE)
> > -			ret = strncpy_from_user_nofault(str_field, (const void __user *)str_val, STR_VAR_LEN_MAX);
> > -		else
> > +		if ((unsigned long)str_val < TASK_SIZE) {
> > +			/*
> > +			 * Synthetic events may fire in any context, including
> > +			 * kernel threads, which have no user memory to read.
> > +			 */
> > +			if (unlikely(!current->mm))
> > +				ret = -EFAULT;
> > +			else
> > +				ret = strncpy_from_user_nofault(str_field,
> > +						(const void __user *)str_val,
> > +						STR_VAR_LEN_MAX);
> > +		} else
> >  #endif  
> 
> Instead of adding all these crazy checks, and then we need to play
> whack-a-mole when we add a new one that triggers the warning, can't you add
> a helper function for this?
> 
> 	strncpy_from_user_trace_nofault()?
> 
> Where it can be used by places that do not care if there's an current->mm or not.
> 
> If you are reading user space for tracing purposes, it may be done from a
> kernel thread too, and that's not a bug. It should simply return -EFAULT.

Is there anywhere where it is valid to call strncpy_from_user_nofault()
when current->mm is NULL?
So the check could be moved inside.
Unlike access_ok() (and friends) this is a slow function and no one will
notice the extra check.

Thinks more...

I'd also have thought that kernel threads won't have anything mapped for
user addresses, so the access will fault, the fault handler will see the
flag that 'nofault' sets (or itself check current->mm) and return -EFAULT
instead of trying to fault-in the missing page.
So the extra check only affects threads that have mapped user addresses but
don't have current->mm.

David

> 
> -- Steve
> 

