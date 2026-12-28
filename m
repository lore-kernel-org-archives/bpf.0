Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798445481;
	b=rAVE+ta7GJ3OaJ1QnLbcfpCxgTu2XbBXdUwUNlIZ1/WxvkLE/iCWLBp3e5jQbOGSxMkx
	 obJY/djaqljl0YPJpCUJnx7DZgkkxB0AODqtdef65P72c93aizNU7kmEbwR+exOF+O5Ea
	 +5QH+sCx07sMipF10Qj4tlfgmK4MgLTZGWfE//GhAvGBfj0N/uuaVbhwRckjHCfS7iBLG
	 fHL1a2AdFp7JmogTEBGBDDDcVSExuWQbPqCI59RYXu28rEddHZnnLzNZB7TBCwTM310uh
	 oPhFN49ZjxaSZ3C8f9/8gRxU/ixBrShpoCH2431GssrT9/gAhB4HeTI2knF/CLumsRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
	b=v9E2CADxwLQOZOBCFFM8qmqL+nUzHds2KiFzSh9qf7WZtVNYX5nOhCwJLHz2tMVvOXeM
	 E1uD8mUFcUx6w30WCC+bxhRT3eUlc8RY1hWMX91h5XcirSKxN1M01Bmu1JUocmeuVLj9E
	 IGz2bm6ggHCQ5xuiEmJowRwgZi8d3ORUKJpUd0kDfcMJTWKUzrZ4SR03++eC0Iq3CeIw8
	 2PjWEpeUjAS0OvxrDnnzva8S/PmVcAHJkAputgnkEwDaJ1OfWzj7R42km0Zv8E1trIPdV
	 jlxKh7khVwPjHjAoieB7nGl07rQB+dNn1L4kPvI4cqhJtLl+JpjXNOBQoui8AFLZSUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="UBfXM/oI";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.135
Received: from mail-yx2-f7.google.com (mail-yx2-f7.google.com [74.125.224.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74659606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 08:11:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74659606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBfXM/oI
Received: by mail-yx2-f7.google.com with SMTP id 00721157ae682-8b91f27840cso15317777b3.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 00:11:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798445479; cv=none;
        d=google.com; s=arc-20260327;
        b=VSgjeToTwTnWKnlpKQJghyVo89zCsH/0d3oVvgIfBTPL+ZUtJcl36xpv01251HJQJC
         rdnYF/c9w5YYR/uW06evpQeMASd+7xGgezZOn+9PMPca8QykESSumVWISGJ4fMeEc3CO
         4I01nIkcmKinKYm6iGb42ZuDdX3/fnyGBBY2ynQQvH4kvjNdoyuWfvhSNw4LRC+mNfTa
         8ZhszLsmTguV9/t4R/aN4rvU4epfNGsCaewAkHUW9OsHSbGHED0sAxPS+Ken2x+JdOwf
         oJoPv6TBghxXCWFMLM41xAUWXrC4O0JhyfkyNsRpYLbBqvxtpjwmPzQ8gOZ4DfxhvHyI
         d9Og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        fh=rooYyW3v8TegmH3jcZNuUKBcsIIsdlOcJwB92Tuniso=;
        b=U8R1B1AQg1ZJjmA50omChTSY0rc9j5c2Oi+7SXGRSG6LwWGvoJ4xiAymekEvoEG3Lf
         0lrADc46lQsYWyl+WHAWHrTCuoWgR8A4PFnocfJekQ7MCEAQRp5ehwk9zQ2OtCZkXCSx
         iPL4p/i2YSqsQ1etB1mGoRvHEna4LxLboYpx2RUuIs/HgI8mNluk0GUNzIhPNDZb4twa
         3F0ECmzPnrwGsxHv7DB2Ec7+uhyEy5PdLJbxFWGAA1/UG/x2ijnbA9/6LC398nspjTgf
         y3LBC9rm8oUBx0MZOAZVLx+/fLzLK8bfRTCv8GDzKLE6z/SjHTj2ON2v+G+cTZRD8HmX
         iPkw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798445479; x=1799050279; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=UBfXM/oIu2+6NsbbkvuGO88JkLJalXq467Nv7rWidO6ahH+wcpN8ps4ETbT/jtvPpr
         v1gtTV1RyejibUgiHkK3Exze1gw2QitgubaPh4QBPPtVnNckdwK9HTooHPhXoIK/qOb2
         N0RBFq2ygH0wBLAm9Pjq7f/TXJgPAyOpSN/RmC7nkFXvLgWMYVbVxwkgKbnpkD85Q9s/
         0KDnHfCZFgWY/GPY/3gUh1No4dDYDH9j2qQaj/kF+tqOylILolZ30ij616Xu46RMzvPh
         2mk6UgfgCWH2zkH8+Ax6QH0MXN/YM3pFjj0LupB2lX+zZ0vKxSetriPwbsyhkHaX0FM4
         MNEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798445479; x=1799050279;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ww7SRX1so7DC9SKl2XJp/sVqbjJg0AhxeGCx82goGKI=;
        b=N6/xbMoJXoEur39AxUd5WjSZm3r89koa+Y6UlpYFccbGJS93jJaOUXRYZqJWL4GtCv
         1p/705BcNch+Vt10db1Q2IU8UBDYmqEz7HroBkKCURvcgeftlooJpvscNUNWf+2ZKaHn
         ERtcDk3iZU5fKRlbLRBGEjJyjF2IALNxZvI6Yx0IxLIm+UntFvGblsGWhwUHAEwKqhWN
         El6qzuLp0B7d+Mu1kOvKO+dKzijf3V2eseVTS2Bwi8IJrQuNFJqy99GTLOZ1mnE7K8ay
         6Eh6TMy4Wkr0CeH0z8WU8BrgHN6FhvnVS1deeTtNXIojya+w/DH6cLD0s0v1Htm8f6p4
         YPAw==
X-Forwarded-Encrypted: i=1; AL+hErGAdgp7qShlhUalWzMmUHOZ69zgJ6zASvSF0ZCxiiQ6WGWOgnmF4tApJ9FvmAvgU9OWYpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGJe+2rDmz/mH0xk1wFgj0D2GulBJTC4ccWHkf8QGsyBzFiQ39
	GO2rkaISEW5Z7I1bMAiMhmSQqfvg2s5mxGFJbQoXj1zNndFszTShTCZDR1/+6jYWXQBo8dzfhio
	1OzjcIf4dd8VADNn17P1ik9t1LvYV+dk=
X-Gm-Gg: AZFdTZd0lVQpsXMwfgAtFtYlJp43ybMSRXxpZC/4BQJNvY5SbhNcHQ30h2WHtpuawqF
	Ra923AEerVQfeOZ410+RdLOo6CsU9E4iItMvUTqKU7sS4LhJ9XaW6ZxTONcx3LxIpnW+U/92ypy
	jgqoNdKkKUtzr50UfPPKXwshykoYI5k/Rs+/RHBxdriPo4eegLj6j+imt3HwojbKWdIGwrj2+i4
	t4z1pNjKiX6M+OM5PRRV0Dwmv1awsgYo6xB6jsstxtlOBRkfLxzwG0wz3mb8j51wxwT9Tmzeink
	6LgxOLUG4Oe0K/zRnuzf0J9AvUu95l3j9ji6KG5hXRIcuvZFufvumm9vz+Bs/ZnfmDIz8lJW9L/
	ycajrUL4BZACkqR1GF6Zy9DNaFQuKOzKRZYHu/KIKhwHa/b5pJL/Jhva1XMc=
X-Received: by 2002:a05:690c:304:b0:8b9:2178:efdb with SMTP id
 00721157ae682-8b9217931edmr55165487b3.43.1798445479464; Mon, 28 Dec 2026
 00:11:19 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219082030.725312-1-l1za0.sec@gmail.com> <179801484151.179043.13385521005262785384@kernel.org>
In-Reply-To: <179801484151.179043.13385521005262785384@kernel.org>
From: Li Zao <l1za0.sec@gmail.com>
Date: Mon, 28 Dec 2026 16:10:53 +0800
X-Gm-Features: Aa3M54qqHkH5q2EOk8u_4FGZ9_cJ3zYFIFZY715gjqgW8y5KARilOte4FSYrqUY
Message-ID: <CAAwbnpfZkcwQh0j+H+45g7V2b3EPTphpDU=_RjwKx+4wwaJ5_Q@mail.gmail.com>
Subject: Re: [PATCH] gve: free XSK buffer when DQO redirect fails
To: netdev-bot+sashiko@kernel.org
Cc: joshwash@google.com, hramamurthy@google.com, andrew+netdev@lunn.ch, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	ast@kernel.org, daniel@iogearbox.net, hawk@kernel.org, 
	john.fastabend@gmail.com, sdf@fomichev.me, jordanrhee@google.com, 
	nktgrg@google.com, kees@kernel.org, eddiephillips@google.com, 
	maolson@google.com, jeroendb@google.com, willemb@google.com, 
	pkaligineedi@google.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	bpf@vger.kernel.org, l1zao@zju.edu.cn, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 4:34=E2=80=AFPM <netdev-bot+sashiko@kernel.org> wro=
te:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 1 (1) =C2=B7 Medium: 0 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwor=
k
> know by including "pw-bot: cr" as a separate line at the end of your repl=
y
> (one such reply per series is enough).
>
> - [High] The fix is incomplete, and its commit message gives a wrong
>   reason for leaving XDP_TX unchanged.
>
> Pre-existing issues:
> - [High] This problem wasn't introduced by this patch, but the patch's
>   premise, "A failed redirect leaves ownership of the XSK buffer with=E2=
=80=A6
>
> --
>
> gve: free XSK buffer when DQO redirect fails
>
> This patch frees the XSK buffer in gve_xsk_done_dqo() when
> xdp_do_redirect() fails on a DQO AF_XDP zero-copy queue. The goal is to
> stop leaking the UMEM frame. The XDP_TX error path is left as it is.
>
> > Keep XDP_TX error handling unchanged because it has separate ownership
> > and conversion failure cleanup.
>
> [Severity: High]
> Is the XDP_TX path really fine here? The conversion failure cleanup in
> gve_xdp_tx_dqo() only runs when xdp_convert_buff_to_frame() returns NULL:
>
> drivers/net/ethernet/google/gve/gve_rx_dqo.c:gve_xdp_tx_dqo() {
>         xdpf =3D xdp_convert_buff_to_frame(xdp);
>         if (unlikely(!xdpf)) {
>                 if (rx->xsk_pool)
>                         xsk_buff_free(xdp);
>                 return -ENOSPC;
>         }
>         ...
>         err =3D gve_xdp_xmit_one_dqo(priv, tx, xdpf);
>         spin_unlock(&tx->dqo_tx.xdp_lock);
>
>         return err;
> }
>
> In zero-copy mode the rxq memory model is MEM_TYPE_XSK_BUFF_POOL, so the
> conversion goes through xdp_convert_zc_to_xdp_frame(). That function:
>
>   - allocates a new page with dev_alloc_page()
>   - copies the packet into it
>   - sets mem_type to MEM_TYPE_PAGE_ORDER0
>   - calls xsk_buff_free(xdp) and returns the new xdpf
>
> After that, the caller owns the page.
>
> gve_xdp_xmit_one_dqo() can then fail without taking ownership of xdpf:
>
> drivers/net/ethernet/google/gve/gve_tx_dqo.c:gve_xdp_xmit_one_dqo() {
>         if (unlikely(!gve_has_tx_slots_available(tx, num_descs)))
>                 return -EBUSY;
>
>         pkt =3D gve_alloc_pending_packet(tx);
>         if (unlikely(!pkt))
>                 return -EBUSY;
>         ...
> err:
>         pkt->xdpf =3D NULL;
>         pkt->num_bufs =3D 0;
>         gve_free_pending_packet(tx, pkt);
>         return err;
> }
>
> On that error, gve_xsk_done_dqo() only increments xdp_tx_errors, and
> gve_rx_xsk_dqo() only calls gve_free_buf_state(). Nothing else keeps the
> xdpf pointer.
>
> Does this leak the page allocated by xdp_convert_zc_to_xdp_frame() on eve=
ry
> failed XDP_TX in zero-copy mode? One example is the XDP TX ring being ful=
l
> under load.
>
> The non-XSK path doesn't have this problem. There the xdpf lives inside
> the RX buffer, and gve_xdp_done_dqo() calls gve_free_buffer() on error.
>
> Could gve_xdp_tx_dqo() call xdp_return_frame(xdpf) when
> gve_xdp_xmit_one_dqo() fails and rx->xsk_pool is set? The commit message'=
s
> statement about XDP_TX would then need updating too.
>
> > diff --git a/drivers/net/ethernet/google/gve/gve_rx_dqo.c b/drivers/net=
/ethernet/google/gve/gve_rx_dqo.c
> > index b4dbfb1ba39b0..349b42d60fc2d 100644
> > --- a/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > +++ b/drivers/net/ethernet/google/gve/gve_rx_dqo.c
> > @@ -687,8 +687,10 @@ static void gve_xsk_done_dqo(struct gve_priv *priv=
, struct gve_rx_ring *rx,
> >                       goto err;
> >               break;
> >       case XDP_REDIRECT:
> > -             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog)))
> > +             if (unlikely(xdp_do_redirect(priv->dev, xdp, xprog))) {
> > +                     xsk_buff_free(xdp);
>
> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. The
> commit message says "A failed redirect leaves ownership of the XSK buffer
> with the driver". Is that true for every redirect target?
>
> It is true for XSKMAP redirects and for conversion failure (-EOVERFLOW).
> For DEVMAP, DEVMAP_HASH and ifindex redirects, xdp_do_redirect() converts
> the buffer first:
>
> net/core/filter.c:xdp_do_redirect() {
>         ...
>         return __xdp_do_redirect_frame(ri, dev, xdp_convert_buff_to_frame=
(xdp),
>                                        xdp_prog);
> }
>
> For a ZC buffer, this conversion allocates a new page and already calls
> xsk_buff_free(xdp).
>
> __xdp_do_redirect_frame() can still fail after that, with -ENOENT, -EINVA=
L
> for a missing ifindex, or -EBADRQC. __xdp_enqueue() can also fail:
>
>   - -EOPNOTSUPP when the target lacks NETDEV_XDP_ACT_NDO_XMIT
>   - -ENETDOWN or -EMSGSIZE from xdp_ok_fwd_dev()
>
> The error label only traces and returns:
>
> net/core/filter.c:__xdp_do_redirect_frame() {
>         ...
> err:
>         _trace_xdp_redirect_map_err(dev, xdp_prog, fwd, map_type, map_id,=
 ri->tgt_index, err);
>         return err;
> }
>
> Can this leak the copied page on each failed non-XSKMAP redirect from a
> zero-copy queue? The driver never sees xdpf, so it has no way to free it.
>
> In that case, the new xsk_buff_free(xdp) here frees an xskb that was
> already freed. It does no harm only because xp_free() returns early:
>
> net/xdp/xsk_buff_pool.c:xp_free() {
>         if (!list_empty(&xskb->list_node))
>                 return;
>         ...
> }
>
> The core redirect error path seems to have been written for drivers whose
> xdpf lives inside their own RX buffer. It doesn't handle frames that the
> core allocated during ZC conversion.
>
> >                       goto err;
> > +             }
> >               break;
> >       }
>
> --
> Sashiko AI review =C2=B7 https://netdev-ai.bots.linux.dev/sashiko/#/patch=
set/20261219082030.725312-1-l1za0.sec%40gmail.com

Thanks for the review. Both findings are valid.

The XDP_TX path does leak the page returned by
xdp_convert_zc_to_xdp_frame() when gve_xdp_xmit_one_dqo() fails after a
successful conversion. v2 now has a separate gve patch that calls
xdp_return_frame() on that error path for zero-copy queues only.

The second issue is a pre-existing issue in the non-XSKMAP frame
redirect path. v2 adds a separate xdp patch: xdp_do_redirect() copies a
zero-copy buffer without releasing the XSK buffer, returns the copied
frame on error, and releases the XSK buffer only after the frame has
been redirected. A failed redirect therefore leaves the original XSK
buffer owned by the caller. xdp_convert_zc_to_xdp_frame() keeps its
existing release semantics for XDP_TX users.

The redirect patch's commit message has also been rewritten to drop the
claim that every failed redirect leaves the XSK buffer with the driver
and the XDP_TX ownership claim.

v2 is a three-patch series. It was built and exercised with a restricted
GVE/XSK runtime harness (no GVE PCI function or real AF_XDP socket);
details are in the cover letter.

pw-bot: cr
