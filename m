Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411278;
	b=qPNSwLgY1Foq4YUdH0L5E2My+A+l7SZwmPQjgVjatQWWSxsN73g7gLvo2y98LGrAfORX
	 nE/UwKvl2DUi17JeDr2HJdOIC+7WPfFENgDsEI6SAhfo8YnxE5VKN46NTAqoENAPlZ7zA
	 nOF5lImtyJg+GWAMaaYZVxnjF5pxlDzuTl8nvbg1a3O+eny1E6zK1oZJJ8hacbZypRWL9
	 I38+cKwY5MLHslBS6d5SjWneN6CHV8nL4X9G3PYle+6etyxwj7w4rfSrjeqguHOiqCuRr
	 TfLTZ0KEaQ7O3NK6AkLEqPI1g0ceybJOfxsLJrNH+ti4TAk3yuC52YMhPB+S3AeYbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411278;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dSESMu+eeylKFcT/VsGqdFVi71/BKnQf4JtKIga44Fk=;
	b=hAn3TuiOnfXifOyCytYGeSqQlVn8Us07IRCHvLvSIDFZUs672lbG1Rz6JhTtwjlTPVu6
	 nwWZNmUw/N4Kxh5YVc0Ph0GXNDKngrFGh93YEYELWwkW8Bq7oqXBZJT3yJFogTxjd8Gd0
	 u4jDskpopp9A29AuRHGhSZN+5BtlDjO0YXfgVshbLaWqGHYTdkBpKYuufDEp8kU/BLs/X
	 q7QGdLSBwaX0Wby43/3K7cmn6xZP3nFDKRZMex8s0R38+nB3de6V8tkGbi8/F9Cdo2Syn
	 kPd/rsS1mzbB8Ndqr7r6wYVFurWzeyhZkeXdDuhKVuJrJzswugfriZZhVYpjTvsbxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfK32JyX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA34B606A321;
	Wed, 16 Dec 2026 08:54:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FfK32JyX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E228D1F01565;
	Wed, 16 Dec 2026 08:54:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797411278;
	bh=dSESMu+eeylKFcT/VsGqdFVi71/BKnQf4JtKIga44Fk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=FfK32JyXV4QvON55eFSfqcLTNA99fKDzNTKtHPsphuKKhOrSVOk4lKiRSlFqtIVOm
	 NTfuOCe+AysYmta0EyoSX4fg9B8HpR8fMLNMykPtyMkcUL7PkbwL2anM0qfvzYyTHO
	 UzXK22ZSHhVXscGVvN3iAt93POK+FBcgBjzDS9aylu1AjP0f+PFZjUvAohHal+Gtw/
	 RA+68/klToY+XZL8XTZVqg+x1hxvAq2RxHva8eQJ1yoLu4oB8IG1ziXo/CERbgXHVA
	 7pnLb8yRhk1qO4QlgtIRuI4HKKK6pQgSnL/iuKyLXDaz/U53ISTOAbQl5qbaOsPkxY
	 7B38r7bhqg/4A==
Message-ID: <c279e912-37f3-48a3-b727-7cd880897c33@kernel.org>
Date: Wed, 16 Dec 2026 09:54:30 +0100
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH net v2 0/2] veth: fix lost NAPI wakeup with threaded NAPI
Content-Language: fr
To: hawk@kernel.org
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, ast@kernel.org,
 daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me,
 bpf@vger.kernel.org, mkroemeke@cloudflare.com, matt@readmodwrite.com,
 kernel-team@cloudflare.com, simon.schippers@tu-dortmund.de,
 willemb@google.com, toshiaki.makita1@gmail.com,
 Florent Carli <fcarli@gmail.com>
References: <20261209135831.191149-1-hawk@kernel.org>
From: Matthieu Baerts <matttbe@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261209135831.191149-1-hawk@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Jesper,

(+cc Florent)

On 09/12/2026 14:58, hawk@kernel.org wrote:
> From: Jesper Dangaard Brouer <hawk@kernel.org>
> 
> On ARM64 servers (Ampere Altra Max) with threaded NAPI, veth TX queues
> can stall permanently. The peer rq has rx_notify_masked set while its
> NAPI is idle. Producers then skip scheduling NAPI, and nothing drains
> the ptr_ring. With a qdisc, the TXQ stays stopped, because of commit
> dc82a33297fc ("veth: apply qdisc backpressure on full ptr_ring to
> reduce TX drops"). Without a qdisc, veth silently drops all packets for
> that queue.

(...)

> Patch 2 has a context-only conflict with net-next commit 5c959d1a51fd
> ("veth: wake the peer txq in the middle of the NAPI poll"), which
> changes a comment next to the re-arm hunk. git am -3 resolves it.

It looks like there was another conflict with a more recent commit:
ff60ff141a3c ("veth: disable preemption between the NAPI mark and its
wake-up"). I resolved it this way:

================================== 8< ==================================
diff --cc drivers/net/veth.c
index 601019ea1e82,add764c9127d..000000000000
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@@ -308,18 -316,8 +321,15 @@@ static void __veth_xdp_flush(struct vet
  {
  	/* Write ptr_ring before reading rx_notify_masked */
  	smp_mb();
 +	/* Once napi_schedule_prep() has marked the NAPI, the other producers
 +	 * leave the wake-up to this caller. On PREEMPT_RT the callers are
 +	 * preemptible: with threaded NAPI, a preemption here would hold the
 +	 * wake-up back for all of them.
 +	 */
 +	preempt_disable_nested();
- 	if (!READ_ONCE(rq->rx_notify_masked) &&
- 	    napi_schedule_prep(&rq->xdp_napi)) {
- 		WRITE_ONCE(rq->rx_notify_masked, true);
- 		__napi_schedule(&rq->xdp_napi);
- 	}
+ 	if (!READ_ONCE(rq->rx_notify_masked))
+ 		veth_napi_schedule(rq);
 +	preempt_enable_nested();
  }
  
  static int veth_xdp_rx(struct veth_rq *rq, struct sk_buff *skb)
================================== 8< ==================================

Is it correct? So keeping preempt_{dis,en}able_nested() where they have
been added.


(and the following one was auto-resolved)

================================== 8< ==================================
@@@ -1038,21 -1009,13 +1048,17 @@@ static int veth_poll(struct napi_struc
  	if (done < budget && napi_complete_done(napi, done)) {
  		/* Write rx_notify_masked before reading ptr_ring */
  		smp_store_mb(rq->rx_notify_masked, false);
- 		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring))) {
- 			if (napi_schedule_prep(&rq->xdp_napi)) {
- 				WRITE_ONCE(rq->rx_notify_masked, true);
- 				__napi_schedule(&rq->xdp_napi);
- 			}
- 		}
+ 		if (unlikely(!__ptr_ring_empty(&rq->xdp_ring)))
+ 			veth_napi_schedule(rq);
  	}
  
 -	/* Release backpressure per NAPI poll */
 +	/* Release backpressure before NAPI may go idle, and after every poll
 +	 * that veth_xdp_rcv() cannot wake in the middle of
 +	 */
  	smp_rmb(); /* Paired with netif_tx_stop_queue set_bit */
 -	if (peer_txq && netif_tx_queue_stopped(peer_txq)) {
 +	if (peer_txq && netif_tx_queue_stopped(peer_txq) &&
 +	    (budget <= PTR_RING_BATCH || done < budget ||
 +	     __ptr_ring_empty(&rq->xdp_ring))) {
  		txq_trans_cond_update(peer_txq);
  		netif_tx_wake_queue(peer_txq);
  	}
================================== 8< ==================================

Cheers,
Matt

