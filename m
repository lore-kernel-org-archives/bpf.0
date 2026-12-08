Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796695303;
	b=5JS7vCE/K34hdrR2g8e05Yp+XybjWU9AYumz5fXVuo3RGYgcH779Oq57ZJN58NNyi0qP
	 bO4OB8EtmrK0c3BG8Q2lBJv7gwQeh5XfGDwC5s7O+5GEfsHnIP7bZx4Wt5RenP6EV7FPV
	 N3Nl3PPv+qofWXa+1suHNCLS74wYrNNOELq7nO6JppIOUHBZ6Vn25t0dHyryqkttk9lYE
	 wR6rm8zrrSyawmxn2AHNc3JgZxis2ORY1lIwol6JyI23mzqOywuREW8QyXhAoieo/gBvA
	 aCQG4wy1HbMjDLI3y+mJF4UiZweUtEQL3WkHUN35nsMz0gwMlYw2HMWlHBBFhzr4Nhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796695303;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
	b=aOc3dRW9rjVBNwiFngn0GlR3Hgy3kBfCF9a6hw3K+ub1+JfLzUO7Zitq71CyoMop/lSZ
	 NybT+bwbiVQr+OHPKO0HHGNsA+j5q59DTTGW0UNv3gH4eIQ3myCXLGxBENKqTGtrqr+b3
	 uksTkMUbJbrF69m8tZapya18PRoDGeBW24SdbAiT2qNcxwjz2gURUYCbeA+xXvMOg+gDk
	 DeB5JbiIGGbFnXAjaeueXLJSkRjMG900kSElsDvQhsTb3GKFp1fO6vUHSIYZpzPFWJCSk
	 11csskJHakRu7jIm3mI5RoipWV61jdvb+W+aweIqXgi0L0ZEx0QqsHjQfrs6En6Znmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--willemb.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="SLxJ/Az2";
	arc=none smtp.remote-ip=209.85.222.199
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97BA606A687
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 02:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97BA606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--willemb.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=SLxJ/Az2
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f26dd2165so1054974885a.3
        for <bpf@vger.kernel.org>; Mon, 07 Dec 2026 18:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796695302; x=1797300102; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
        b=SLxJ/Az2pDorLxeW/CYqi5lUouv7q+xMCi0Vd63CILAPCxj/MFtdBnaJ+nZythi2tS
         yhyQukrGgJEc62mThlcGPj5KHBgzc4ygR83eApkFaewxL0caALsrOL8sQ6wC7su4Ku4v
         D07JyEvBoPIft4xHJE8pPMiU93Z6OEFIa8dq3STpa7NSRyHRfvsS4LkyK8/Z6lqMDePj
         C+1eOzjZ8lGb5+9XaylMK5V418RYVv+oSnyWkIWgDtUdzHc9JcMNjRzWrNBSyw2Zi5Jv
         0OCLg4jyK3FB5xNFaq+LKRRwQJEbKyun1pr8R+82SRiz0DlLsJaQeHoPb/NET/DDtoXB
         zuHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796695302; x=1797300102;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pq1usGkdXl5gxjt6gciKKh45D20358kEciT9iN6uXeI=;
        b=BGw1VFm1322Sgr9YVRIXSAB4fBd3xMp6BDo6cUNcMaaLlqwiPRrsBDcyMGlbvT2mln
         W4Wmyf83PgpWOZkCBGr0BlbbH9Nb6CdVqx7+48HL4eG5lxtz35bPUUO/8tWc6+xZtkPF
         tF5SfUtXE59Cl7UehLHNMApniDDjCJJPjqwbhjkLETf3kaPZyeDFsnzrF/yqR1J3kH7f
         LRXAKobBr7PV955efoXL1L+/vegM0z7Yek/uBPeLvXFQSPevTX028uQGzUR+4hu844gU
         64m+5s3PLgxdcVN033JMMSD33zb9uav8tP9cKqE0PRqwOp25MYTzhb2kmjO3Pi3lteNV
         Hqxw==
X-Gm-Message-State: APuU4Z+hJaNyUOr4Eh21trQnZhOtLsoOz3yF7gIwAnEzBonjIbG4lR0a
	QtbEPGnINt0lALVBXxoyGTRy0imxDJ4Grt6iDWFGp5EH+wAN8cYMicfoLTnTssBOkh4w78wdUwd
	Y5RF5/8cnHQ==
X-Received: from qkau25-n1.prod.google.com ([2002:a05:620a:a1d9:10b0:93f:3244:fe19])
 (user=willemb job=prod-delivery.src-stubby-dispatcher) by 2002:a05:620a:1725:b0:93e:f931:a886
 with SMTP id af79cd13be357-94a82dfe4a6mr1869963985a.57.1796695301478; Mon, 07
 Dec 2026 18:01:41 -0800 (PST)
Date: Mon, 07 Dec 2026 21:01:40 -0500
In-Reply-To: <b97689c0-d15d-4089-ba64-a7cb5ba3f9f0@tu-dortmund.de>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130094000.2022376-1-hawk@kernel.org> <b97689c0-d15d-4089-ba64-a7cb5ba3f9f0@tu-dortmund.de>
Message-ID: <willemb.2df9ee67dfb4f@google.com>
Subject: Re: [PATCH net 0/3] veth: fix lost NAPI wakeup with threaded NAPI
From: Willem de Bruijn <willemb@google.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>, hawk@kernel.org, netdev@vger.kernel.org
Cc: bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com, 
	kernel-team@cloudflare.com, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Stanislav Fomichev <sdf@fomichev.me>, Toshiaki Makita <toshiaki.makita1@gmail.com>
Content-Type: text/plain; charset="utf-8"

Simon Schippers wrote:
> On 11/30/26 10:39, hawk@kernel.org wrote:
> > From: Jesper Dangaard Brouer <hawk@kernel.org>
> > 
> > On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
> > can stall permanently. The peer rq has rx_notify_masked set while its
> > NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
> > the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
> > dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
> > reduce TX drops"). Without a qdisc, veth silently drops all packets for
> > that queue.
> > 
> > The cause is a missing write barrier. __veth_xdp_flush() stores
> > rx_notify_masked = true, then __napi_schedule() sets
> > NAPI_STATE_SCHED_THREADED with a relaxed set_bit(). On ARM64 the second
> > store can become visible first. An awake NAPI kthread on another CPU
> > then runs a full poll and stores rx_notify_masked = false, and the late
> > true store lands after it. Commit 68468d8c4cd4 ("veth: fix races around
> > rq->rx_notify_masked") opened this window, when it moved
> > napi_schedule_prep() before the store.
> > 
> 
> Nit: Please state in the comments what exactly the smp_wmb() pairs with
> in napi_complete_done().
> 
> FYI: netdev/contest couldn't apply the series, see patchwork.

+1 for both.

Please also defer patch 1 to net-next as it is not a fix.

> For the series:
> 
> Reviewed-by: Simon Schippers <simon.schippers@tu-dortmund.de>

