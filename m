Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.215
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797470717;
	b=WjFU8QQ3T6/eMHAGlwg/WIDa2rnGl+U6XyvYGaoP8mbTQtZcbuIYlB9ahaN6wc+IV4bh
	 Cib9Dn8q//rpxkQZm7A4XxbuDMrl5QahCA2fAKPlPc/Xc8dcE/CSTAfaRqTQ4fILTAtmA
	 Qe8h8Xg3EXn5lS4aEaB2ZHzTwYzrfYXN53DKg7PIy7DCa+FxcjqPmLEqHDs5/wSn/MAbh
	 JUdL9w6S47Xvpzg3vJwTYg5GduHmYpjCobr0imQ6TaFiJ/9WwxS7bdWiNcGNsDPsbt8U+
	 NRFDBKUe2EQ1Hcui/XGVjBHW7kKUJ7HrDGYPMIrom/PxnO5VScyixhQXYcAIZqetxXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797470717;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=aDZLtibfAA6SIh6MT9X/QLLn9rufv8O9XON1ugd2MOc=;
	b=gxJFX9EqH2VKgI6uOcYDRzSlKJO+gamUEqQ770kwJfCOPG7UuYiPJaIL5zeysYCVLksR
	 K8qqzkNVHrPE9kMHc0OhhZLvgvUo+LjWdBIAY7zRaQ93kxZ1kE0cmsRdcZ90jRLFHpMEb
	 /IU/ZfatNSZ4XLz+PzzR8WOCcVv2Zw9U6EtpG1xKe15Uqaenk3IUKACPTcqmY8zVxoiT+
	 7wvaEMKWmOXFlUwAEXLmCRnYsPjq3mEdstxUtx0oiHQulJXck3OW6oDM7uU8Ra3iR0Fjb
	 jXsSxEeVLxcBqG79SNWN7fC59xkM0FAy3rEkS8XCnuWFcG+kZvTKNIX2lPnaXKoGXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rO9sqVPj;
	arc=none smtp.remote-ip=91.218.175.215
Received: from mta0.migadu.com (out-215.mta0.migadu.com [91.218.175.215])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2A8A606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 01:25:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2A8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=rO9sqVPj
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=doKgeDlIwuZfClrBp8n49u6JZWC8D6b3VmH6d6UL8Y0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797470713; v=1; x=1798075513;
 b=rO9sqVPjq2lyozEwvz18p9ruLTcGq/YQHRh6perB796nCjgiA6O/FTLshKCJKEKTKb+ILmj/
 cw5Zvj6Z8i1VriuGYQT3G2hnyORoEFq2D3elNZvdIB9Es/0L36zV1NZSjiEb++9cdLtZPoR5Oe6
 PljStP0jyCvRuy74SI7k0+2Q=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 628353227a7281f4;
	Thu, 17 Dec 2026 01:25:11 +0000
X-Mizu-Trace-ID: 628353227a7281f4
X-Migadu-Flow: FLOW_OUT
Message-ID: <af0c8f42-5a02-4c19-9e78-ff5acd6b10af@linux.dev>
Date: Wed, 16 Dec 2026 17:25:05 -0800
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/4] uprobes: Don't stall fork() when
 mmap_lock is busy
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, oleg@redhat.com,
 peterz@infradead.org, ljs@kernel.org, jannh@google.com
Cc: eddyz87@gmail.com, memxor@gmail.com, mhiramat@kernel.org,
 jolsa@kernel.org, akpm@linux-foundation.org, liam@infradead.org,
 surenb@google.com, david@kernel.org, vbabka@kernel.org, hughd@google.com,
 kees@kernel.org, mingo@redhat.com, tglx@kernel.org, x86@kernel.org,
 gourry@gourry.net, martin.kelly@crowdstrike.com,
 andrey.grodzovsky@crowdstrike.com, linux-open-source@crowdstrike.com,
 linux-trace-kernel@vger.kernel.org, linux-mm@kvack.org,
 linux-perf-users@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216034126.786115-1-jp.kobryn@linux.dev>
 <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Language: en-US
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
In-Reply-To: <DNMI008AK7YW.1EILB8ME2WB5D@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/16/26 2:08 PM, Alexei Starovoitov wrote:
> On Tue, Dec 15, 2026 at 07:41 PM JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev> wrote:
>> Just as v1, this series targets bpf-next so that BPF CI runs the selftest.
>> I can rebase onto another tree if preferred.
> 
> Once you respin the patches 1-3 should probably go via tip tree.
> Later selftest/bpf can be applied via bpf-next.

Ack. Will do.
