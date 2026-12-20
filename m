Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.80.4.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784747;
	b=iQLnBnI3EscHQ/G2OIBbXePRA5GIE1tH/zQchoaE3aVFdRHIBK970dQHnQ2zrteG0sQr
	 QkZPF/R43RWs3RNdJBc/rXViR+ostTmGLwTsv4ye2EaZYU8AWyTDUkqgVnHz+CDE4+w/L
	 kstHLuVOZzv0Wr2ZwHyANb4lvIOnjs+GJPyuXb9i4aHt7qa/em6mP3aLOvWYsNAtXA3uc
	 +6EvVR3n4y2RhhWkOGfkztvIAITLUge0RL63DcKuu48O1sqrNMJurKpUk1Bi43mGHYMLN
	 3WbS7mwDtr4e5QwekJHM6Oe4uIqapSwd8g2bFeM2oZEI8KseQGcYcPGKqdnRaYXLLKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784747;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:Date:
	 From:To:Cc:Subject:Message-Id:In-Reply-To:References:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding:X-Virus-Scanned:
	 X-Virus-Status;
	bh=9fJ9DbX3HIXClPSUS4iWzP5FCfPiyWVnnBtmKaUPqWk=;
	b=l3PuxuQDDyC9XmrHLESaWlM6nLl7P/sGuLuBdiXSUClvy544uJdHuA4OY6vkiRmpSAi8
	 G7tm19ljPcze5cavvzo+fsLec5DchW73SEt12Xls9117Skpvqn34cOaUJDIcNxUSSVJXB
	 Lipf93xRfmI78xwmRsEGOLsVPshuFFPbeoSw0ooz1XLJDqxJL7/P9kGu+xi3K7P6+E8ec
	 0dhstYTTgwUOQtpm5dSHZ187uZb3VlGlKbCkbXMREB2U//wtCeue77Hqcye1nslOixx6J
	 zEe1X+W1h+J6xaRmQGEGUbjr/LYAAq7iBY5YVWXoZBuIhALsIRDxcszZvzuvGUxf5Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniroma2.it;
	spf=pass smtp.mailfrom=uniroma2.it;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=u6APi5sS;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=s8oIqxyf;
	arc=none smtp.remote-ip=160.80.4.32
Received: from smtp.uniroma2.it (smtp.uniroma2.it [160.80.4.32])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4FA37606A31A;
	Sun, 20 Dec 2026 16:39:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA37606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniroma2.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass header.d=uniroma2.it header.i=@uniroma2.it header.a=ed25519-sha256 header.s=ed201904 header.b=u6APi5sS;
	dkim=pass (2048-bit key, unprotected) header.d=uniroma2.it header.i=@uniroma2.it header.a=rsa-sha256 header.s=rsa201904 header.b=s8oIqxyf
Received: from smtpauth-2019-1.uniroma2.it (smtpauth.uniroma2.it [160.80.5.46])
	by smtp-2015.uniroma2.it (8.14.4/8.14.4/Debian-8) with ESMTP id 6BKGc2PN002531;
	Sun, 20 Dec 2026 17:38:07 +0100
Received: from lubuntu-18.04 (unknown [160.80.103.126])
	by smtpauth-2019-1.uniroma2.it (Postfix) with ESMTPSA id 42D731209E1;
	Sun, 20 Dec 2026 17:37:57 +0100 (CET)
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=uniroma2.it;
	s=ed201904; t=1797784677; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9fJ9DbX3HIXClPSUS4iWzP5FCfPiyWVnnBtmKaUPqWk=;
	b=u6APi5sSCHYH5KUBhamsNRIRlJJI4BKtDxETRDQjxb0YD4+dB+6Kag3ZHfzVoNadRAFqzc
	i31qLqCrSfGu1ACw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniroma2.it; s=rsa201904;
	t=1797784677; h=from:from:sender:reply-to:subject:subject:date:date:
	 message-id:message-id:to:to:cc:cc:mime-version:mime-version:
	 content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=9fJ9DbX3HIXClPSUS4iWzP5FCfPiyWVnnBtmKaUPqWk=;
	b=s8oIqxyfP5zqQ6E9xeTSR37/FklJte5tOL97TH6gRFRhi3Yw8p6t66lXToTXZIkeuQIaeD
	LdX2YNPTUag28rJwt7YG974wfQe8T8PgBrgw8ZCczaavUAH5y5FHon7998SDLAL2Q/kA9Y
	XXHDaa5JOlVhuW/AXpNyamAsqkR8XjkdcYOrjGhMqjRHDS1VHKhD9CDrt9deBlfIt8Y9jd
	xhkjGy+DR/8PqYtzobTtB/MNYwRAnRhZJJvsmUjT9Mr0r9sXfF8XSKuSIMxoiHQknI6S3T
	rZtX4KT0ikH0eH4eQWHB1TOtuwR8rRRNrPs9jP1vNiHoKzYhMKgcixS8bQqoHw==
Date: Sun, 20 Dec 2026 17:37:56 +0100
From: Andrea Mayer <andrea.mayer@uniroma2.it>
To: Lee Keon-Hyeong <leegun25@proton.me>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org, davem@davemloft.net,
        edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
        willemb@google.com, horms@kernel.org, ast@kernel.org,
        daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
        memxor@gmail.com, martin.lau@linux.dev, john.fastabend@gmail.com,
        sdf@fomichev.me, Stefano
 Salsano <stefano.salsano@uniroma2.it>,
        Hangbin Liu <hangbin.liu@linux.dev>,
        Andrea Mayer <andrea.mayer@uniroma2.it>
Subject: Re: [PATCH net] seg6: reset IP6CB after BPF End.DT6 decapsulation
Message-Id: <20261220173756.efb8f1b18e7e622c3575edc7@uniroma2.it>
In-Reply-To: <179755031766.264047.2738421551197204319@proton.me>
References: <179755031766.264047.2738421551197204319@proton.me>
X-Mailer: Sylpheed 3.5.1 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Virus-Scanned: clamav-milter 0.100.0 at smtp-2015
X-Virus-Status: Clean

On Thu, 17 Dec 2026 23:32:09 +0000
Lee Keon-Hyeong <leegun25@proton.me> wrote:

> The End.DT6 action in bpf_lwt_seg6_action() removes the outer IPv6
> headers but leaves IP6CB(skb) containing offsets and flags from the
> outer packet.
> 
> When the inner packet is delivered locally, ip6_protocol_deliver_rcu()
> can use the stale nhoff to access data beyond the skb head, resulting
> in a KASAN slab-out-of-bounds report.
> 
> Commit f967455fb2a5 ("seg6: reset IP6CB after IPv6 decapsulation")
> fixed this issue in decap_and_validate(), but does not cover the
> End.BPF path.
> 
> Record the decapsulation in the per-CPU SEG6 BPF state and reset
> IP6CB after the BPF program returns, since bpf_prog_run_save_cb()
> can restore stale control block fields. Reuse the initialization
> logic from decap_and_validate() to preserve iif and IP6SKB_L3SLAVE.
> 
> Found during an LLM-assisted code review. Reproduced with a
> standalone userspace program on v7.4-rc7 and net/main
> (f6d1bb828be5), both built with KASAN and BPF enabled.
> 
> On patched net/main, the inner packet was delivered without a KASAN
> report. The existing lwt_seg6local BPF selftest also passed.
> 
> No kernel source modifications or fault injection were required
> to reproduce the issue.
> 
> Fixes: 486cdf21583e ("bpf: add End.DT6 action to bpf_lwt_seg6_action helper")
> Signed-off-by: Lee Keon-Hyeong <leegun25@proton.me>
> 
> [snip]

Hi Lee,
thanks.

Do you have the KASAN report for this? If you do, could you add a
reasonably trimmed trace to the commit message, with a few lines on
how the inner packet reaches local delivery? For a net fix it helps
to have them in the log, as the commit you cite, f967455fb2a5
("seg6: reset IP6CB after IPv6 decapsulation"), did.

I would also like to run your reproducer on my side. Can you send it
to me?

Ciao,
Andrea
