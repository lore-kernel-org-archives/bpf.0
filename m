Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023841;
	b=fNA9ozgSmY1H8CRcKXgZLiVLP7cRhrA8YX2iHiwqQIRxnX5tfijDhHvD3YA570g04MnQ
	 xspOxpN49jwXqeHQUdzAFWCgP6OTUAec4u92zhJkbibA7jqopf/KjoSV8iTZpx4Mm3e0X
	 cUB6naESjnuvA6PE122F2TXvYdLXimsPBMMT38h/ZojucPYcoEpB775a7mrhM/B6zyixV
	 xTdmB09NOH697D3d1CNUdHk3xI+zFY81ltWLKOAzhGgxEi7tl+yFlMGcrIbmdJJazyCg9
	 1m5OJEw1q9Kp0KSf7I8XTIlTK0uC8IE9j+DKly6Vfl+HFspi9IOw/r91Estz1D6Gczw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023841;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
	b=hH6axDeaMQFmhaozA/djav4ZwEopvd8qJmC5ENvw1swzKGAlITWutNf9YofK13gno05M
	 lL35r0o+aiowbiQSOc4votLmGft5lom6onyCR9UGNZeX/ZSwYv89suGnrwZZ8VA7hq27N
	 JB2SH9IDH/4IG57V6+IBhpSUFGmMYxwkcV/rXAxClgVnayND+AoD3amRs+7X8/iJALd4h
	 IbJ0QWmNwgMHJIB2nJ1MkDFvRlMPlzFpjh4NHi3JHLCztjqU36QWhlQDDQePn37p5dcKh
	 GLOuOpXw676Js/UuK7l0992qp5gpRJyn0RyBupSRb3cIRJkYoHWbS9MqejVyhabF4xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+1EApL;
	arc=none smtp.remote-ip=209.85.221.175
Received: from mail-vk1-f175.google.com (mail-vk1-f175.google.com [209.85.221.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72E58606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 21:17:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72E58606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PJ+1EApL
Received: by mail-vk1-f175.google.com with SMTP id 71dfb90a1353d-5f02470d653so421896e0c.3
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 13:17:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023840; x=1797628640; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
        b=PJ+1EApLk4skG5tZcAG8pJ6p4Jz85n1liSKfI1g/p2UPWNeDYWWSa9tQVb8bUK2ykw
         EjOyKtVjC1MWtyQ7AZKN5SS+XkRS4w5S/y1weDtBk2V+UCI8k11DXKyNRlklqHEbineV
         OQmQflWzYbDKqd/ZDUmhNDk5jGUu9UdAY8kajWpJIXZfaXRZ0L/E1gyIkVdaVRH2QqPv
         fW6rZ/p39qMhj0UuLdw7X8sAq6VLir9DlZ22dmGMZTm/4ZsKqa+fo1VwpzX2w/9PccA6
         XQOZ+UFwR5eXFdhIe9RlQOQ4HMkzcOww6A3zrY1fx9wCEjYogdFTb8TP/G4O6g5EpLjR
         iNuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023840; x=1797628640;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i31iE35iyY6HFtVodoJR2vBnlJCn0wSbpC9sFluoWT4=;
        b=FY+Kkypfa2MHyAsrnNEJ7tL61keJ3lPqhgkeNUrM85Si3UY7XQxtO53pY/PuIihZXY
         gQ0i1CB6OP/eXAcI4Am8E7usxLirEBxZwpDNA4CVoRlP0ujeB5EzV3iu4njZOsFK/zJG
         opAk9xAVL4IUV4WgAiFPcuAC7vTsRE8XaC6xgdoySMhaDwfXM0DaZ/iqWmQdpw/fzeA6
         0UPrvAlJiSrjM+OdMhTPsFpHaXjIuLgjtiZrh3V7B+c0vp9/xWLOT63QDuCzV35blO6M
         nb0Odx/9mL+Xh5V2opDlF7h/BJmrHkRDJ6L1IQmUO+hv9hkXKWX9ruEVjr5nvoGzlogc
         HznQ==
X-Forwarded-Encrypted: i=1; AL+hErFLXsgkBj3Z4KTyGZZ4zbB5uu7PeP07BYYoIiRbOZ8K4g5CbheWTCKRVLJ16PK52VibdzM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEH2R+v/gbHj69g2muV0QeRrs2MRd97zQMpIiA1oKYRK8dkqJoA
	whC9BeU7e73DUEs+zzEoJHhbN0WAc9KGNf+YyetPg6i1dBS1Qtm8oN8Y
X-Gm-Gg: AZFdTZfs0KnPYEFjdo0RcsMwaqHizS2VADhUciSDaugnJNDu3wCH5WeJhTwYmdQ0UYt
	Wx85h7plboCc+QHd9FNuH7wqJ/0a4pSYLjsFTl+G17VS5BkzKODYf6xiVJpNkwKYGPL8a33NZhO
	lphoBkqtk/hdB5JTzceU5qrTfStdr4nDVKVC0lrJzPu6LxhtuGdHCJT/gRcSkEMqvSVhS1kmpze
	oJGp4xHEmE+Jqw7P6v4ZYIBhziFNTdHAVSj8AERq3mrmdrqTnwzNJDWqLhdBArgCVzzVZf2dvYu
	dOxCnWPUE0qiRPehBA1m7Ws8up25IK4L0KB1/iHbfx+c907jchUFnT3XBGaUEOA1BsfbKz+qcmD
	NBfxKnuHTxEr/2AKq4H3nDyFGI5B26nR2dn6ScmmDHoYg7OcUmfLPNO03W2rjwhJ8gtuvrOri0Y
	WJG+FFsVLTudsYHZRUzSsI/OqR7Vp3UY89Li7k0ZbTA0icA7QBFA4dMQSJPKlpQ8nSWPgTV70zc
	YCxAM6JpPb83c7Ljw4e2EfgbU3EgfJL/cwkRfg67z71e9siQh2xMcIgudHpRxR/9gmNXZAc/wL5
	/YnrbwU43DGD7pAavd7JbSG7xH+vocVjCE7Dg6u3T+BFc+VcoQLB98g3aDEVELXn7+wsB2q7pbv
	tAkdBtVz8r9Jp2KqbdOKgClsbQ8GtyoBzOA==
X-Received: by 2002:a05:6122:e169:b0:5c9:66f7:2f23 with SMTP id 71dfb90a1353d-5f067486912mr3291529e0c.2.1797023840141;
        Fri, 11 Dec 2026 13:17:20 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f17c4cdcbasm197616e0c.4.2026.12.11.13.17.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:17:19 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 13:17:03 -0800
Message-Id: <DNI7S40CWTPP.2KBI8AL7RQE4A@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next 07/15] net: support XDP multi links
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <20261211123044.4037985-8-razor@blackwall.org>
References: <20261211123044.4037985-1-razor@blackwall.org> <20261211123044.4037985-8-razor@blackwall.org>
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

On Fri, Dec 11, 2026 at 04:30 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> @@ -6771,6 +6782,7 @@ enum xdp_action {
>  	XDP_PASS,
>  	XDP_TX,
>  	XDP_REDIRECT,
> +	XDP_NEXT,

An AF_XDP prog that shares the device will do:

  return bpf_redirect_map(&xsks, ctx->rx_queue_index, XDP_NEXT);

That drops every packet. XDP_NEXT == 5 and action_mask == 3 in

  if (unlikely(!bpf_net_ctx_get() || flags & ~(action_mask | flag_mask)))
          return XDP_ABORTED;

Bit 2 of the flags is free.
Should __bpf_xdp_redirect_map() accept XDP_NEXT too?

> +void xdp_clear_redirect(void)
> +{
> +	struct bpf_redirect_info *ri = bpf_net_ctx_get_ri();

This will crash when a driver runs XDP without bpf_net_context.
'ethtool -G' on cpsw with rx traffic:

  cpsw_set_ringparam()          current->bpf_net_context == NULL
    cpdma_chan_stop()           drains completed rx descriptors
      cpsw_rx_handler()
        xdp_mprog_run()         a member returns XDP_NEXT
          xdp_clear_redirect()  NULL deref

Same in nicvf_handle_qs_err() and in mana_poll() from netpoll.
A prog that returns XDP_PASS doesn't crash there today.

bpf_redirect() and bpf_redirect_map() overwrite the old target anyway.
Pls drop xdp_clear_redirect().

> +	if (xdp_mprog_uninstall(dev, mode, NULL)) {
> +		xdp_mprog_publish(chain, &xdp_mprog_empty);
> +		return;
> +	}

An error doesn't mean that the driver still has the wrapper.
ice drops the prog first and can fail after that:

  close(last link)
    ice_destroy_xdp_rings()
      ice_vsi_assign_bpf_prog(vsi, NULL)
      ice_cfg_vsi_lan()         fails, xdp_state[mode].mprog stays set
  BPF_LINK_CREATE
    xdp_mprog_attach_link()     new_chain == false, no XDP_SETUP_PROG

The attach succeeds, but the prog never sees a packet.
Pls clear the state on error too, like dev_xdp_detach_link() does.

