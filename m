Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482726;
	b=SNqt3vrDTaT7wjEoMKRXPOCebsFE/+9aRmZ+KKXgPOQepwWp0wFCO1VUhqKAN+PH2L1H
	 TIMuftfiGId8unOa2XXOLH0/Bfn2/VP2xFM6d7TBd28S4bBrqSnr2eitV/8c+yTJIhg9R
	 o2t3XvxiElQKFiGeVvT8sUwbnjsFGpsIrZHI//LIantRXKtMxTXR/+50Nzrzyc8GXdjfc
	 kF31oRBbOfIvYbPnl0jva3wVN/uVn0MueM/3YV/R4ZOd5UzHdyvpGlNiEjilVZcc+VD7m
	 0KqFc9rMVPr5pprN0Pl3uf44GP4FrPpSoalxpbOROx2gaioVo9jLjnHT9WFnaNbEUqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=sa8+UAcP0DbWhjQJsYgmM6VMQjDiikp0ME4vPvk8bZQ=;
	b=XarcR5xlj/RxDDGqSKKK8mtRqv2a/mP+sIc7sIbxFyzx22FsdKylsWvw1WlLJmIom2l2
	 Re2Ji76A276qlo0hO55SCMTK1lJZfh5S5aZeGHmXG9jFyySjzotxvUA1y/v6K/sVZdix/
	 AtQeJduJVERoL7ryDJHgxc9mBvGWdHjar3npt0qLVcMa7pFYNk88a9zxKKzwALaeDqfqW
	 Ou2blBkVX1nqRXOo3HRnV7EthHnyP5UBSwLDHD8ZrfAaju9W+lzIeCpBeJlUzEQvuLm57
	 6dfT6h00pIaJ/nOS+KH7Kl5srbi9svTqPIlAsji8qsmqjKM+p9nBgeFp01DzxotGhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIRCovoy;
	arc=none smtp.remote-ip=209.85.217.49
Received: from mail-vs1-f49.google.com (mail-vs1-f49.google.com [209.85.217.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BF2606A329
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 04:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BF2606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AIRCovoy
Received: by mail-vs1-f49.google.com with SMTP id ada2fe7eead31-7db39aa0479so169652137.1
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 20:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482725; x=1798087525; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sa8+UAcP0DbWhjQJsYgmM6VMQjDiikp0ME4vPvk8bZQ=;
        b=AIRCovoyMn8GTgJeqTQzpD5/77FpS/KaGEaOMIiaWwn97D+RkDqIIxB2e/FBQqx2m1
         VS6sZrKcLnWg9/gN4SWLKWpWqtjl3trpz0dudo10ClAM0H2aV/df6hZ3J51hXTn8KGwq
         /sRaDb7LKlhcGw1+grIMmBZRxaLRtGdgg1PGH8CFAK5xyFE4C2RFDbqShIYAD597d42c
         EQDcccNtsjAtD9rybnfcH4IgL7mzaT8UdhdhsIwkjWIF3m2zkogmiy/K0oewfkWxK9cn
         Egc3Tx2M2RjhIRejBsrfbmRx2x1tMZi3YioMm5FBBaXMIbmLsm3QDRpOyneeyluJ7Drl
         ExaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482725; x=1798087525;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sa8+UAcP0DbWhjQJsYgmM6VMQjDiikp0ME4vPvk8bZQ=;
        b=ley1Ee8EaQ5R5EwsNxJTvpMjxR2C/Hlx6SH9ayeeFWkxkV4M2kUINKiVZE1o+dq/K8
         BCHSAFt8uXvDZXvrR5SA/Cq39tPnvHnrEE/rxfss8sSRpi2WihRRdvN3sRq0tqeZ5UeT
         KFp7Yv6rKhO3E3Iq3keS1Nw8VBkUs4PVJPjpSU5vkJAM4Pdl9qLjVnS/mKW7pG3o9Uwy
         +6P6s84h+ebxTPLzTrXE+2qETpCTSPtLNcKKOIWa6KVvs3yEUwhV0642UOxxs46pNd0u
         AtqeE1jcJlDTXWjgrx1IpS4yLC4RFg5fsMnCTo96u8n8dJH6FrOC1oGpOcVcJpS7sGTF
         Pe8Q==
X-Forwarded-Encrypted: i=1; AL+hErE8sqhb+wMcp5SzXzW8kOMogJi7zb7foCPnZM+9FLV6pMW9+8e7vx/8Genfggka4HfPsuA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKVJh9aUw9/7ychFgIINIz/DjoxHvuZw2LxLCtvAew4rlAq9ef
	6taaGa9xS8TbXTNFxMSipQop3MImf/Ec9t/vshaqmVtezo4T/0jaZsKi
X-Gm-Gg: AZFdTZcct9TUeJWf9JtlMozjNceG0Dz+4t8JkVqRtjeL/yzS2YNPWzQgbkpZicyvlOI
	mlTBNDcLqZXtL7fXs6DnZ1tzQ+f8Az1KKM7Y+9Uc0Xch1NnmZ2YQQ0cZ8Gbk+bNxMj+RW3NZeC4
	KqZdaqOWvfwP2ps3e4liiPgZ53bTAJ0cKIJc7HhZ4268a4w5iEUZDhDlW2IvcmGgHE50LANhQA+
	Ngd9KkYpeaHMswxraBr/DN1icug9zI7SFiDnSHc1jrGFq+hPrDxAOdJQy8ja2X2d+wqZaX5hk9e
	8e3iQYg6rUqmAOEfkmbKWJek+zyemvahCzLdToi7TzM02qo2iMIkuXnCWWbVTRGxIq+Bly5c9nl
	SkaUKcKXBWFlN0W3Q6AxZ603pbDsJIo6CRKCFs6VfLAphq4leoy5rCkDf2fyNyXPXTmlUm5pBv/
	KuXi+f50mbDZQhOHMcxmvvJALAVJe3bWpPGMtLJh/wuBAjtoM03SyxQB3xMIBbMgqWhLcVDv1ld
	stC+k2/3bKdU1hgajGNVFYLhLR6QbSzN9IS5gqpKpNzTYr26roqTRy38uj06leiqEwezakzqao+
	SAg4MQKINmUwFgXxVHhliQY3bmDrB06TyaArJl/R/oNbwSK20yVeKOo1EH2bLI3jq/JrwzHBY2w
	L8icpNqmH3/nW6qxKbbizlQ99zq0ixbgs8Cj8mgTbr2jc8V+ERkncP/4=
X-Received: by 2002:a05:6102:2c88:b0:7db:383a:a9ae with SMTP id ada2fe7eead31-7dd5fb03cc7mr739574137.15.1797482724696;
        Wed, 16 Dec 2026 20:45:24 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1701e8c71sm2456075241.11.2026.12.16.20.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 20:45:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 16 Dec 2026 20:45:20 -0800
Message-Id: <DNMQG27LWS1V.F8JKOY7810LN@gmail.com>
Cc: "Daniel Borkmann" <daniel@iogearbox.net>, "Jakub Kicinski"
 <kuba@kernel.org>, "Jesper Dangaard Brouer" <hawk@kernel.org>, "Stanislav
 Fomichev" <sdf@fomichev.me>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Mykola Lysenko" <mykolal@meta.com>, "Willem de Bruijn"
 <willemb@google.com>, "Paolo Abeni" <pabeni@redhat.com>,
 <netdev@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 00/12] bpf, xdp: multi-program XDP
 attachment
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nikolay Aleksandrov" <razor@blackwall.org>, <bpf@vger.kernel.org>
In-Reply-To: <20261213211334.3483437-1-razor@blackwall.org>
References: <20261213211334.3483437-1-razor@blackwall.org>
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

On Sun, Dec 13, 2026 at 01:13 PM Nikolay Aleksandrov <razor@blackwall.org> wrote:
> 3. A wrapper program installed through XDP_SETUP_PROG.
>    Drivers see one ordinary XDP program, so no driver changes are
>    needed, stacked devices such as bonds propagate it unchanged, and
>    driver reference counting stays the same. The chain state is

It's close, but I can't apply v2. It has a use after free in two places.
Today a bond slave holds a reference to the prog that it runs.
With the series it holds the wrapper, but not the progs in it.

In patch 6 xdp_mprog_reinstall() leaves chain->legacy set.
With veth0 in bond1 and bond1 in bond0:

  attach legacy prog and a link to bond0  veth0 runs the wrapper
  attach generic prog to veth0
  ip link set bond1 nomaster
    bond_xdp_set(bond1, NULL)             fails, veth0 keeps the wrapper
  close(link_fd)
    xdp_mprog_reinstall(bond0)            chain->legacy stays
  ip link set bond0 xdp off               frees the legacy prog
  xdp_mprog_run() on veth0                calls the freed prog

net-next refuses the 2nd step. There the bug needs a driver error,
like -ENOMEM in mlx5e_xdp_set().

In patch 5 out_free leaves the prog in chain->entry:

  xdp_mprog_attach_link(bond0)
    xdp_mprog_commit()                    chain->entry = { prog }
    bond_xdp_set(bond0, wrapper)
      mlx5e_xdp_set(eth0, wrapper)        ok
      mlx5e_xdp_set(eth1, wrapper)        fails
      mlx5e_xdp_set(eth0, NULL)           fails, eth0 keeps the wrapper
    bpf_prog_put(wrapper)                 chain->entry stays
  close(prog_fd)                          frees the prog
  xdp_mprog_run() on eth0                 calls the freed prog

Lets clear both pointers in xdp_mprog_free() and call it on every path.

> 4. The legacy program keeps a dedicated slot and runs last.

Patch 6 also needs a barrier. Nothing orders these two stores:

  xdp_mprog_install()
    RCU_INIT_POINTER(chain->legacy, legacy);
    gve_set_xdp()
      WRITE_ONCE(priv->xdp_prog, wrapper);

On arm64 rx can see the wrapper with chain->legacy == NULL.
Then XDP_NEXT becomes XDP_PASS and the packet skips the legacy prog.

> 7. Fragment support is fixed per native chain.

Say one app attaches SEC("xdp"). The next app gets EINVAL for
SEC("xdp.frags"), even with MTU 1500.
It doesn't block the series. It can be a follow up.

> The series applies to bpf-next and merges with net-next without
> conflicts. It depends on 3f2be05c96ef ("bpf: Add syscall common attrs

Patches 1, 2 and 4-8 touch net/core. They still need netdev acks.

Pls fold the diff below into patches 5 and 6.


diff --git a/net/core/xdp_mprog.c b/net/core/xdp_mprog.c
index 85c1779..1455f14 100644
--- a/net/core/xdp_mprog.c
+++ b/net/core/xdp_mprog.c
@@ -128,12 +128,13 @@ static int xdp_mprog_install(struct net_device *dev, enum bpf_xdp_mode mode,
 
 	chain->wrapper->aux->xdp_has_frags = mode == XDP_MODE_DRV &&
 					    prog->aux->xdp_has_frags;
-	RCU_INIT_POINTER(chain->legacy, legacy);
+	xdp_mprog_set_tail(chain, legacy);
+	/* Some drivers publish the wrapper with WRITE_ONCE(). */
+	smp_wmb();
 	err = dev_xdp_setup(dev, mode, dev_xdp_bpf_op(dev, mode), extack,
 			    flags, chain->wrapper);
 	if (err)
 		return err;
-	bpf_prog_change_xdp(NULL, legacy);
 	dev->xdp_state[mode].mprog = chain;
 	return 0;
 }
@@ -145,6 +146,11 @@ static void xdp_mprog_free(struct net_device *dev, enum bpf_xdp_mode mode,
 	const struct bpf_mprog_fp *fp;
 	struct bpf_prog *prog;
 
+	if (rcu_access_pointer(chain->legacy)) {
+		/* Packets in flight must not skip the legacy prog. */
+		synchronize_net();
+		xdp_mprog_set_tail(chain, NULL);
+	}
 	rcu_assign_pointer(chain->entry, &xdp_mprog_empty);
 	bpf_mprog_foreach_prog(entry, fp, prog)
 		bpf_prog_change_xdp(prog, NULL);
@@ -264,17 +270,17 @@ int xdp_mprog_attach_link(struct net_device *dev, struct bpf_xdp_link *link,
 	if (err)
 		goto out_free;
 	xdp_mprog_commit(chain, entry, entry_new);
+	bpf_prog_change_xdp(NULL, prog);
 	if (new_chain) {
 		err = xdp_mprog_install(dev, mode, chain, prog, legacy, extack);
 		if (err)
 			goto out_free;
 	}
-	bpf_prog_change_xdp(NULL, prog);
 	return 0;
 
 out_free:
 	if (new_chain)
-		bpf_prog_put(chain->wrapper);
+		xdp_mprog_free(dev, mode, chain);
 	return err;
 }
 
@@ -290,7 +296,6 @@ static int xdp_mprog_reinstall(struct net_device *dev, enum bpf_xdp_mode mode,
 			    prog);
 	if (err)
 		return err;
-	bpf_prog_change_xdp(rtnl_dereference(chain->legacy), NULL);
 	xdp_mprog_free(dev, mode, chain);
 	return 0;
 }

pw-bot: cr
