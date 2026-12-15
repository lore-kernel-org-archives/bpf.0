Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354432;
	b=QVeiFNQuY4d+xN+9BJCmKaNrVMjdoHLuYhsByrThT3ZOkKW1ca1CNwmy9yAcbss2dsTv
	 w12rfRhfshtgvDTBgZGzQsIHj8kbf0xwN8JSJiSDV7KkD64L0YJLkkYHANTnRuHY2YRKM
	 r9U+g5UyXLw8H2aCWoIRfNcY8CdnTpw00w9FSEnxjkKw8TMKWHlzby7uVqJDAi9TS8qDN
	 mcfU+JNxIzkqhkigQIW082wwHD9Cg22WBbnrt94HocObTYjFjF3ZtCfPo2bBPhW4mXrBA
	 kOtaQy/oT0bli9HflTPzMpJ5Omwe+R/kOxsMbB21Tu5dYf4+L0PFAYh00AyDE5qEDiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354432;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=V/EC1ZBgN7iIAMcg8TGIX7a1P63jX8Db/V27yTw3C4E=;
	b=FNC2L/pUGcXE3XJZEzYt+1wQXOPG3v+sFxCy0HKeFttHNkWxyaDhfPbn/ttmsUuVjhY0
	 HCHV70HupYF3QaPqNfc9ga9TEXGUwaj2Iotf1FNLa1pfajmC8g0E20J8f2s3rTogKZQjD
	 j1Ohh4u5bBFnOSwGXbWkhcarvXw5bkZBpTsE9uGzjIRmmSYIqZe+We3pAU5z2cb+s7eAt
	 sV3jHG6cqdPQqd3JNUgSoYetMPWUbDmLs87jjL4n/x01SRE6TH7EsDSHTUedknfRHd6Ve
	 atL7uSg1Jd0wN5ytwWLXxjqE6EQ93/aKfbIFnG6ERB68eM7TOuMOkuEmFL3xXrkWUew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kroah.com;
	spf=pass smtp.mailfrom=kroah.com;
	dkim=pass header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=FJ2COg+M;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N29NE91f;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA81F606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 17:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA81F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kroah.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kroah.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kroah.com header.i=@kroah.com header.a=rsa-sha256 header.s=fm1 header.b=FJ2COg+M;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=N29NE91f
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 341977A00AD
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 12:07:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 15 Dec 2026 12:07:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kroah.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797354430; x=1797440830; bh=V/EC1ZBgN7
	iIAMcg8TGIX7a1P63jX8Db/V27yTw3C4E=; b=FJ2COg+MEQSjfXOEYdy0qC06jP
	tP2gzjrSh40E48uL/LswHa1YnY4R8Tsrb2jao6xRjNh/LSTjMgFBYgV4d/e/aCQs
	enRDV2R9CQm1sEcp2DSIHDTPJcOPhknrfui0MpKHGumngbjgXz9Yn+lMrMGXYEsZ
	2ne2AwfWf4FXPdJF4gB35pF8uvedrPKfWF0MpEt9jVBV0aWV9uCC1KgUSAFOb8Ld
	VOdyl6bL6zIOFdQTl6P8A687EJWv6TOH/Mi9ZBR0RbrVlWfNFWYicJlx8qViO2Qr
	1pW7SzZtkTaUQxFZ8FqUGEou3AfI/pkvxE9tVPF3MwoCIftWGv02kgDKy/8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797354430; x=1797440830; bh=V/EC1ZBgN7iIAMcg8TGIX7a1P63jX8Db/V2
	7yTw3C4E=; b=N29NE91fHa163KZeLVfY0KQSGQyM9uFwNgJ6lIPOpebvKOpYx2r
	Cww4haeoxXTTHh/O49wnjzlL1Z5pPUv0a6QjCzKKapPXQkyeC+4g30PVt6TCxpoy
	zsBOsPQTzGixKmz+wa9KXnv9iR8nGwZNw0mvOxjTFDdrS2+KZIfwG/bKVYhoGt6c
	Fk/0lBGP9gUo2jCc8YF0+D4f2L/4D3KkeudbAI06cU85GLCssKjRdIT7RcCD4Rt9
	7C8d+E3quO7hlrlKjhiND7tktXeUz/TMz3znR1FDsWKwKsNXlqBGgqOFwW7JuMX4
	qWrKb2ghGCFFvQtN+gE89qW8ldeCdM3qtyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=kroah.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797354430; d=kroah.com;
	mf=PGdyZWdAa3JvYWguY29tPg==; rt=PGJwZkB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:MmfRpfyOqcdWfgv28+ZtQv3vK3ZA6groY1pVxqARn5clQxs
	BqOIFJ2YHt9tHDkoI9OTU1F4CrZQIUZZJ9nr+d0Lcb+TK/wvWS4HdPdE90uJJHtQ
	gJb3yzqcucBl0vYjXIqO87PtcVEbcTtfAW8TmCxCPdHV9ssyE6r3iB8zXwPpRiD6
	P5P1Sii20W3PwhxRJR6h80Wj5VRD+95POq9m/kNUBLYCXclNu6RNQCtfnqfzM+K5
	VYxfdGldz44xdQaNGIbFh2qK0K/NYqZlAqV8gXe5xBOokbCGKwqRaQrFNUGV924c
	d1hHF/osU/U4rKZkTC2ltr8tEqPp9QHFlXTdKbg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:QcGCVPX7pmc0FxmZ/Ei6JmR7GDvRioRmFdf2TCtQ6ms=:T1kvn4PtYgZd5OXXWdCwY67mfnZ/2DIb0SvxS+cq9yE=;
X-ME-Sender: <xms:vnMhazDfI95UHtxb2X6ibsFG_IuPCi2RLmdkvLLHCg5j-RmkaYpE3Q>
    <xme:vnMhaxs4ffKyamLE705BlUYE4RJ5jaJgcp4qcf8pHj11blNMUPcP81TfBBwY2n6n0
    63sciTYycZ4ZMS_FwBamGTcUrERk5Cc05QjhlwV2j_A1c5RR1U>
X-ME-Received: <xmr:vnMha6LnF2wwLPPlISVV6wTKPRlqzxdTPn_K-SeVqQ6VOzGRFIZ6x-BsIKQIUFMxvsLYdsTj6bBH5rUlXyHZ7pvG>
X-ME-Proxy-Cause: dmFkZTEHBQ1Yi6L3+IaZbdpnVlbwQcUrwpuY979LtiwVGHX+VJF+wJ8tqSN/7GnedNGzot
    81YWCnlwhAh3GBmiXTUUnjiBPPbPzxOtZaNqE4b6JMJ9Tz69uGtd0uwmM8gFVY8kl3h3BC
    Tu8/vCIDdmjBxKBl3TW8LpP8dCGTUPbcfhSquTQH7ZwTDNMo88+wDZUSLGDsvG/sriWeV5
    pI2Z1wAZQwMCLQ/J4WaQy1B3IJ4kIxiswrTdFk/VMM89lYerYNhuqZuZNA4bDo9/hMJhFd
    FXootYt7j4a5lfBGT4B3ppx+LNFQdZJ5VdjuAhBZhMvFBQBK9u0M9TaC47lwqCXulc1rZ2
    OfDRdkeDFFjL62J0Ks6PKL6cY5t7jUZAIrOD7LAqUozciFdP9SHLoMr1S+CnccTHLSemed
    XY4Rvmu+o5HDevbwxy4zwP0Rynx52/lEDDVvkprvFyxnvSeZsLSXStR1/+auSpVtAfvAxp
    EKy4ZssiIU+LTCw6rUsTNbdcnvysbqqmnCnEc+2bf26rworgvyRlbWrwykB6O5RLeCN0yh
    rWObBskHOVGTl3rFf0nv2gP9YB1jDDcVMT2zhw1j4FuORTBmaWs61aYPbE4dpCuW9gqvVO
    t9uJRJ/qKcFH6yR0IBN5jBxYwutI6/SEqlTnzhFB4V9gDuK4ps7Hh52KeH2A
X-ME-Proxy: <xmx:vnMhawayGei-wTDavHrSfAvzEeevtPybo_R70YdJdS8-t5z90bqUYA>
    <xmx:vnMha0B0uDG04d0aEvnC_jPYkrsXrP8TsFNzlEY0prPe24QzhDXqfg>
    <xmx:vnMhaybS34WCzxudvCIifyNDq31GVNRh7_fAmrUP6kBRQccnP60ZCA>
    <xmx:vnMha0m57ZU520XFY54jhtbiCmjm3oi5T2aP50K4y5mv2XoFhdPxQA>
    <xmx:vnMha1vh9tOooW2NH0gBWWncTy-W40R7hs5rTYT0uoOM0zRRKx000y4r>
Feedback-ID: i787e41f1:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 12:07:09 -0500 (EST)
Date: Tue, 15 Dec 2026 18:06:56 +0100
From: Greg KH <greg@kroah.com>
To: Wijnand Modderman-Lenstra <maze@maze.io>
Cc: stable@vger.kernel.org, bpf@vger.kernel.org,
	Eduard Zingerman <eddyz87@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>
Subject: Re: 6.1.y: ld_abs subprog exit backtracking fix (CVE-2026-98085)
 missing
Message-ID: <2026121549-eclair-swear-0013@gregkh>
References: <c38806ca-f061-4315-955c-b42e101105e5@maze.io>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <c38806ca-f061-4315-955c-b42e101105e5@maze.io>

On Tue, Dec 15, 2026 at 05:49:39PM +0100, Wijnand Modderman-Lenstra wrote:
> Hi,
> 
> 6.1.y has carried commit ee861486e377 ("bpf: Fix ld_{abs,ind} failure
> path analysis in subprogs") since 6.1.183, as de1055e7f9e6. It does
> not have the follow-up 387b1baefbb7 ("bpf: backtrack_insn(): Handle
> ld_{abs,ind} subprog exit edge", CVE-2026-98085), which went to 6.6.160,
> 6.12.114, 6.18.57 and 7.2.7. I assume it was left out because it does
> not apply: 6.1 has no backtrack.c, no bt_subprog_enter() and no
> per-frame backtracking masks.

That is correct, so what exactly is the problem?  Please send a fix for
what you feel is needed.

thanks,

greg k-h
