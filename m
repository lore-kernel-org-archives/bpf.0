Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796357600;
	b=Tf2EbF8bmYqPgA/8ODRl3oNbP1CmvmnuACDqtDIAGc9zpYi+F2z9xzqmi+X6Cyy2PHBg
	 mwBIB2iu1pEEBw+RtD0GKNo5c4ceOouiDbxmpClmCtoF9ECHcf8+XcitAZ9By0Dr7aJm7
	 +jFdXjIhDinqpWz2Y1Kf2SypG0Fsa3w38CgE3a4DD59x+ZhMe09toKnH9Omeaq9kW39yv
	 oI2x0IW+SgRvzJw35r3/fxerj1M3sxLHUE7QXxIaDWmvxnDJj0MvcXodblRX7UgS/lf4b
	 XFd2zkuLwiP1EpbJqaYTaM728GAborczYqClffXQ7NnXaPRKdd4aePFXmWlHA/pu/Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796357600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Subject:From:To:Cc:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
	b=MwChzdeIEmYvsBxhVpI8UZYPRrcC+R9CeXbxlEwKjqSo2YT6cZ7LjXqblgghkVDxP2Ln
	 AlKbYTPwKZVTE5lfY/P0A7150hQ6X3Y0votEXrrS0Fla3IX9X7sKyz/8f/fmuPK7yktxc
	 Rrpa5HHWpXudRmYapqo2z2VLBtHc9DC8bXTz5TR8AXudV0vtnjQnhW7yHgNjm6oXNFxy1
	 +mXYZyohgLFEMC1MQ3FGjJiYmz5JvZZ0G7DAw4O8yE4SHJWWx9JBIb8gmf4lA/2llFGGS
	 lvnSFxB6jp5OiL6vH9Rcev+xJ01kbZEYPt1G3amM6mIOCy1jopDa7Lwe1PqTL7n7geg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96C2606A32F
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 04:13:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96C2606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NLlrBV6b
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f05b465cd1so3934795ad.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 20:13:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796357599; x=1796962399; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=NLlrBV6bMjMuuwfqYwX2+aa7wpE1C8Kl9Qe6joNosDnIVdDsAAGzxKblMhOq0alFVg
         98AvHxu3vKrxJhBSmbmZS7h2cWrw65krvmY69OmbKsYUJYW1N47wwTjfEy/D5oa56bLv
         pb6100LI8N6ZZG66g3txUtmcBKh5Z848Ca5+YxIi3WGzFg+LS03A/5r8NlEtby6QSjoC
         02yTg0qgKL3F2Btdr1bLps3NkvEdwiqLJsI+Qo7XdthbaqRP17MCOuTeYNgoz+upWJ6k
         QokM3LNe0S18sIwXwYG3iWcsIgkjHxFAqNY38mRcw3YEy9USl5PoWL1SFhChn5pKAWQc
         UEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796357599; x=1796962399;
        h=mime-version:content-transfer-encoding:references:in-reply-to:cc:to
         :from:subject:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2T9SOQdtMgEZ0nsypx82zdApNcsamhHsM7+owQtjyqQ=;
        b=XjUG/UJrFnWg0q1MjZMNcDuj7SJb4EHC7BJtDZ1S4eO1qWzUTetN4r+x23V5qorjcI
         gRpQ9b+nhttLSaRNpvOY8XsVwRBD7dKMNrgRvMox2jIGEOPE1knRc94HzwC+Y7rl4cOI
         W6zpHIJPqsg5j/QeOwafvGeTHX+Vcdruu63FzyUWQubdo9IRN9HwUQ0cyJ84icUgGPNQ
         FV0aAEAf+h1M7DhlwU9rLHBbHYhXvg+FBmcbE04x89jmxKTl4xrvI21MGM6BDRdYMdg+
         PogR2ZiIvPWxgaUZVc9sJVbGbzHOq2BasCM7pVUbGKmLrBzN0Aaau7/pOW2lbNXYQINz
         0lsQ==
X-Forwarded-Encrypted: i=1; AL+hErHssy5Lyj5KjWNPLcaTluhrSVW1rD+ZF5+IxUbwkZQ5h5XlqsmBuD6yLRUE1OerE23Lqmw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+leHpLD+Tpkk6admPQia4NMlVWMQKAGwR3ivDrO8YIapsGxeI9
	JuKqrerYBk5DyoNcNbtzUDmEf3RNCGRZoRtHRP1ohDQfZyLUrr9O5hga
X-Gm-Gg: AZFdTZfiRXFRZ5UpFbDuCUMil/MUsRpdEXvp6MGL5/AjSfmBx+u7XNDNpq9IWsbjTxC
	aMBM3WhZv2H6FEt2OUhWrWPcF2MI1AsZgtttJjXCpgmyLD3Z0zgLq8WUC5SPuwPAmNc13J3QDb2
	vl4Zd8oANJEEbCr4P/Vc/NgyczID7hHEkRBA6McyiRCXV+ilHhQt16B+hDOWfgzzDWNNtzdY3hg
	WniTWawK494pmKt52cpEIipP4yPe6rmkiZ33pZRHhmdb4zEd9qaKURrqcWLKT8h90TqnsUUd9qU
	ieS+Y8WXtgaqZWdZBioO2kLAXAt96RmKmafjf554HqNpUZrCkbCVU3LX9ltRLMsmxBjwCIT86ew
	N+VPoi2EJs9JgLKCidP1j+tjeWcMEflG1mQTleHHpg1u8tZISUH//AoCn9g7VwDn5wXCJ3SQ72r
	PgZEJDlrO5xMdlwRlYcmP3mqEb2/yLE7QxGXBt2j0rUz0gLR/Hkt5EFPPgb8yY7PUrUpEwJreMZ
	gM32S+TUUX4u4Lc+z6ipSRf9hhrVM1C2KT7sQi0HBUIp1W6Qjm+LhmktiJNDSwGENGFvP3vW4Z7
	IO7+44d6XbezI5JHHYrmLLLqcq1l9Y3spSFmZl+qh/HoJSlNygFVEF0jzfoEqlTOhHHQUwl9Nnu
	ZqHYudG6wrCXdCfn6HGAVVlxfBvWHzgmYte4=
X-Received: by 2002:a17:903:b86:b0:2ef:e32d:b4a0 with SMTP id d9443c01a7336-2f1ba1a2115mr6466795ad.31.1796357598724;
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de120fed01sm642969b3a.19.2026.12.03.20.13.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 20:13:18 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 04:13:17 +0000
Message-Id: <DNBNMFYXZ875.S209ZT3GLW1J@gmail.com>
Subject: Re: [PATCH v2 15/16] selftests/membarrier: Check the memory
 barriers of each thread
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Mathieu Desnoyers" <mathieu.desnoyers@efficios.com>, "Peter Zijlstra"
 <peterz@infradead.org>, "Ingo Molnar" <mingo@redhat.com>
Cc: "Shuah Khan" <shuah@kernel.org>, "Aniket Gattani"
 <aniketgattani@google.com>, <linux-kernel@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, "Paul E. McKenney" <paulmck@kernel.org>,
 <bpf@vger.kernel.org>, "Naveen N Rao" <naveen@kernel.org>, "David S.
 Miller" <davem@davemloft.net>, "Masami Hiramatsu" <mhiramat@kernel.org>,
 <linux-trace-kernel@vger.kernel.org>
In-Reply-To: <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
References: <20261127185822.158216-1-mathieu.desnoyers@efficios.com> <20261127185822.158216-16-mathieu.desnoyers@efficios.com> <DN6E6AI3KW0Y.GIGIAPTDZFS@gmail.com> <c2c22a4d-c254-4247-9822-0773d03270dd@efficios.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Thu, Dec 03, 2026 at 08:44 AM Mathieu Desnoyers <mathieu.desnoyers@efficios.com> wrote:
> Is this split acceptable to you? Or do you see a way to observe the
> scheduler barrier without kprobes on instructions?

Split is fine. I don't insist, but try get rid of kprobes...
sched_switch sets OWES_BARRIER in two cases. On x86-64:

  prev->mm    barrier after the store to rq->curr    hook
  ----------  -------------------------------------  ----------------
  another mm  write_cr3() in switch_mm_irqs_off()    tp_btf/tlb_flush
  NULL        mmdrop_lazy_tlb_sched() in             none
              finish_task_switch()

Another mm: loaded_mm != next.

NULL: I don't see a hook, but it's one branch.

Then read_kernel(), scan_function(), probe_sites(), sites[], the
cookies and the "probe hits were lost" warning can go away.
What is lost is the sync_core() check of patch 16 after a kernel thread.

tlb_flush is defined on x86 only. Hence the "?" in SEC(). Turn autoload
on for x86.

/* switch_mm_irqs_off() wrote CR3. */
SEC("?tp_btf/tlb_flush")
int BPF_PROG(tlb_flush, int reason)
{
	struct cpu_state *state;
	__u32 zero = 0;

	if (reason != TLB_FLUSH_ON_TASK_SWITCH)
		return 0;
	state = bpf_map_lookup_elem(&cpu_state, &zero);
	if (state)
		state->owed = 0;
	return 0;
}
