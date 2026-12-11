Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=129.217.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796980967;
	b=JxHHDLxh6f72pKi7Jh3matF+5izZl1zmdmNtk6PWhoQ5tsvnTx/QibKwTATJu7Z/dAXr
	 ZENx7tjRgBlIBFWDRp0OOCIPAZew2ryA5mw2Q0+RGPool/HEATIrq3iBG9AstzWe8nr8f
	 GDstBZnbdl4is56nj7mY/1icYJoJCmVwkbx5uxTPSILhKl+s/mDYKOVxf6uma5HeVrq/d
	 5nSv1mop/RS1E03vJ4Cxlz0zk0gF1plhvu6Q8rJIVpcmRgNPaJjKq0QOflYesUFNjPSyf
	 iXVawfY2sK0lX33Ggcap6rqvQP3VeONrxNp2mqu6qFtxEnTWR9vFiij+ku2DNaxhZvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796980967;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Yo1nLbKB0SEaznVP+Jlws9Uwcph/DxglHBLoJdRRViE=;
	b=yNkCvCrrSrmUtG3E1uU8EgcArXl+vvAnt3YOMuFgrfzLIx2ve8xAAVVJawqrtX/GtuKP
	 3EglSVSiRRSnvcmwyBxm2hkPSlA1TcX+6EMiE39jKER48MLhRXrfQbaftXJXGMSmeiqf/
	 4uBEbM0N2JfH4oezMDMq6bM78R91BcHXP6J7X1ERP9ldScCAOWWttyxLz5B/J7XuWuI1/
	 JGoXlpaZcHUutvhqBVtD1x2yZbcFguIc49zYCmQ11U36R35Hg0cdeIaE0s+HcQH/YGeC4
	 o3AVEV3u3D5vn4gePAFRrIyShqVWB1epNLWqAXRmUxET9mtX0x2H5RY2hZXrF+UWOEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tu-dortmund.de;
	spf=pass smtp.mailfrom=tu-dortmund.de;
	dkim=pass header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=KdLa+nVh;
	arc=none smtp.remote-ip=129.217.128.51
Received: from unimail.uni-dortmund.de (mx1.hrz.uni-dortmund.de [129.217.128.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62775606A31A;
	Fri, 11 Dec 2026 09:22:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62775606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tu-dortmund.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tu-dortmund.de header.i=@tu-dortmund.de header.a=rsa-sha256 header.s=unimail header.b=KdLa+nVh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tu-dortmund.de;
	s=unimail; t=1796980916;
	bh=Yo1nLbKB0SEaznVP+Jlws9Uwcph/DxglHBLoJdRRViE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KdLa+nVh/5XgkkYSsgqB4IuxqBY5vWYe75K7+JOUf2ejZcS4J3b1MKxNexe2H0TjJ
	 6R868fBzWHz4SS4jNGAfBSxoWK1tH3H1aUcwOgoffdZidWAD6jES8VBQ6VuHkwv58e
	 4GRtx8xRkcT6FNlviUprc9zVFYmzwJTZVkIyvTM4=
Received: from [129.217.186.248] ([129.217.186.248])
	(authenticated bits=0)
	by unimail.uni-dortmund.de (8.19.0.13/8.19.0.13) with ESMTPSA id 6BB9LrBx006460
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 10:21:53 +0100 (CET)
Message-ID: <7466e19f-8b66-428c-ac01-44607b3af40e@tu-dortmund.de>
Date: Fri, 11 Dec 2026 10:21:53 +0100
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
Subject: Re: [PATCH net-next v8 0/4] veth: add Byte Queue Limits (BQL) support
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
        kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
        horms@kernel.org, corbet@lwn.net, skhan@linuxfoundation.org,
        rdunlap@infradead.org, akpm@linux-foundation.org, ast@kernel.org,
        daniel@iogearbox.net, hawk@kernel.org, john.fastabend@gmail.com,
        sdf@fomichev.me, j.koeppeler@tu-berlin.de,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        bpf@vger.kernel.org, Chris Arges <carges@cloudflare.com>,
        Mike Freemon <mfreemon@cloudflare.com>,
        =?UTF-8?Q?Toke_H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
        Breno Leitao <leitao@debian.org>, kernel-team@cloudflare.com,
        David Laight <david.laight.linux@gmail.com>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
Content-Language: en-US
From: Simon Schippers <simon.schippers@tu-dortmund.de>
In-Reply-To: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 20:05, Simon Schippers wrote:
> This series adds BQL (Byte Queue Limits) to the veth driver, reducing
> latency by dynamically limiting in-flight packets in the ptr_ring and
> moving buffering into the qdisc where AQM algorithms can act on it.

Hi,

I will handle the Gemini review [1] in v9, and I will wait for the
Claude review before sending it:

- 4 of the 6 Mediums are the same race (a flush undoing the sysfs reset
  of coal_step_shift), handled by one smp_mb() in the slow path of the
  flush, __dql_completed_batched().
- byte_queue_limits/limit: bql_set_limit() now rejects writes on devices
  with coalescing, as the 0444 mode can be changed with chmod.
- veth keeps one unit per packet, as discussed in this thread, now
  documented in the ABI. qdisc_avail_bulklimit() should not matter:
  try_bulk_dequeue_skb() subtracts skb->len from the BQL units left, so
  it dequeues fewer packets than the limit allows, never more. Before
  BQL it was 0 on veth, so there was no bulk dequeue at all.

[1] https://sashiko.dev/#/patchset/20261208190531.72492-1-simon.schippers@tu-dortmund.de

Thanks,
Simon

