Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108811;
	b=5Q6BbIWsTLcB5s6SUHglTV9V1jBa0Tazyz4fxdeTlC/ZGr0c0IcZMb9N3H3+Nw4xjFbq
	 CV1YA5XJvUz8v8oqep+gc8HqW2D+Uc4Nof4pAYbXAuBJwypK/wAm3oIUt+SEbqGYlMl5O
	 Q44aAnQ5e9MzGsX1guTBozfZlUOXMPtCMpjYgKtR/XJUM3ECtLsR1XPPYwqnqJf54ps4B
	 cGSJqQJCf/pcTGqfZ2a5KpDLAg3lcuJICsGvmkmqhTIKENZXBE/fCKQ81pFrv/qxrvPlV
	 yq+CWbwQmF1hUyfX4+mzDiRB0e3KYnOGm41Mxg7xTE/De3InVOFnooFdQrswzC5t7+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:Content-Language:To:
	 Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=0mM+v5Xl1wfplaywyNifzESGhAhHRUpEePHSwd+3+t0=;
	b=NxF96hZijcloA+vIi91joIWwP3nWiMRo7vc4jGBsvYyTRTM5vW1leCgt+Lodi6THayho
	 72S20XxF6iXiVX/dxhR9ebUaY2oHpfTtXBkePGpKtU2qPPjaPj5EalwmRDceoJrK9sWcn
	 ZrqzZ80PxI8YRWI9pp0nyFuNGhdOTVoZBM8v5PKZiK8oJAKVvlzAWXDTbaxUC8boHZpBA
	 740P6r9ZF9aRwB6lcSt3cTGh9MDHtXKylxIr9zfTwsgGG1Mi6vuNDQNSrA5H56x749D6n
	 27TL511Xvfd7Sy2rkHrYBKfWvE9VPG1BQB8KeARTTW1EHobcIUigW+jFTpdAi5sRZuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gHZhh6+E;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74672606A325
	for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 20:53:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74672606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=gHZhh6+E
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso14677145e9.2
        for <bpf@vger.kernel.org>; Sat, 12 Dec 2026 12:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797108809; x=1797713609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0mM+v5Xl1wfplaywyNifzESGhAhHRUpEePHSwd+3+t0=;
        b=gHZhh6+Eco0vJJC06Bju2rIWT7PICI1JB237KePU61feWfK+ZZw6cykBYPH76OskzE
         8eqCcMft6W320H26f/7WNz0DUVHwjEZc5EsTAkWlEo/3ZxpQijP3Y2H3hjaMNhUyPK5u
         OWycgRwfwHcf02O5a4JBZo49B4H970dcPvpEIXRx/3NdW8Yj0HxLXeMmrI8eC3vxL/bO
         8pMYWSNXikGjUNbQDbOVvVBt3GZ9MCnU/zBr8NEH/hIvcidwla3i3Ni2iGYQtca17JIr
         bruJo85qsBd5oTce+gnBxAaqN2Mk2KABGnEIIp6uMADk/jP9oAExtig4w6qnKebkAV8r
         GecA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108809; x=1797713609;
        h=content-transfer-encoding:content-type:in-reply-to:from:references
         :cc:to:content-language:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mM+v5Xl1wfplaywyNifzESGhAhHRUpEePHSwd+3+t0=;
        b=AdoSdvtTA64wDdqlo6V32n3t/4moerCx1OgHGat3dDmnQPfpjywGAneDDK+ODlx/qT
         LAK9OvyO9NmdjG4RIOHS5yPOs/3br7O+6deXqEiCCVe8aCH48eymTbjZiEtOG3/X++yk
         5idzatVBkSfTH+B1tUogQo1+MT2K9EN+PEWuJpU7JlTLQTZmpM5eygeIqvMFSWL4H6it
         YjpXWp3nDpwftr5wUtfSbscA8rfo8fHMd8UL0blueBB3gVVNdurgWq98sdCq5aaldSdm
         KMkVWWoSWFxdfcVZnCBEpnTbWD3sxRM+11pz76VjpdO56k+HQ0Z01FY8XlvIYvd5Cz40
         OagA==
X-Forwarded-Encrypted: i=1; AL+hErF/vAfZ//IYvIfbl6vfVqiIl7oC2kt7hRhgOnJ4tpIDPZeraN+PFDCDcZFZ7t72lK/eTHQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8SI3CBYdXIkcAuzZ/kxa8F1zCrFK5wxCHX/6Q/7gO2kDAy2Wcd
	tjHTfAqklI8cqNJgFEXPCpOVfMuZAaxDrkgVePc9rfQ9OvKQSTol4NMg6knxPp3b3vQ=
X-Gm-Gg: AZFdTZc3S+QqYZmnRs2wl8bzZJMydzpk7d0tH5xBYNNgudDJn+GHsZDshCb68LbARfG
	CdW406vZMLnxeICcH27IMbhp+VpjkK3+Q69F5+zm63Rt+CqwQ5QBTGbqRY6tAST9wmitk4UUrL5
	jaNpfoYIscJYdjkxv3YChbT5sRe0uys5qclroluXWtyoFLM/hedMbLCjDPWw6igmPsnFAIwWKLp
	tma2fJJaNWnTg9hx9RGVR5xVTZKAgXcJUzMbkO6Y1phGrnO98FfdC/n1tKQG8fG8J0y6y7dyGog
	960IunswIAeauM+C36AomRu+FnM2bW4ouG6e2oE1wGYpdnbRiMdw/lc3y7M/lPxQEQIz7Qaz0+Y
	pF0W/KEl2Z09CZM8bZyrNVFA8RBvORP1UGQgRkTnu06IQrMcAKtvcHZ/KXtBGBBmOG7ujkzp6LZ
	6JhbpcjAlvNzwtoVmv7TWwi+4lqMNQIhKhFtnCKKgVVmC0DuiBMxUVilSNGkuf8bMAe80SZuHtu
	WMsonrlJ3rtTpSeHgCpamHgduqRMDyHgEZFHY61pRBzZCjsfyJg0XAgmuT86qUYpeTiyt8Y3nur
	JI6bJVMMG+ZVoiAnnMLtsJinUyzVoW7KF8gjQLvlOOmWsLHRSBfpun10c9wg
X-Received: by 2002:a05:600c:354b:b0:4bb:6814:7391 with SMTP id 5b1f17b1804b1-4bc34d44fc5mr45510885e9.25.1797108808903;
        Sat, 12 Dec 2026 12:53:28 -0800 (PST)
Received: from [192.168.0.161] (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a496beesm153803945e9.9.2026.12.12.12.53.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 12:53:28 -0800 (PST)
Message-ID: <37fb0dbb-a3f3-48d5-94fe-3359ab88acbf@blackwall.org>
Date: Sat, 12 Dec 2026 22:53:27 +0200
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
Subject: Re: [PATCH bpf-next 02/15] net: track XDP activity through the
 installed program
Content-Language: en-US, bg
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org
Cc: Daniel Borkmann <daniel@iogearbox.net>, Jakub Kicinski <kuba@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Stanislav Fomichev <sdf@fomichev.me>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Mykola Lysenko
 <mykolal@meta.com>, Willem de Bruijn <willemb@google.com>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org
References: <20261211123044.4037985-1-razor@blackwall.org>
 <20261211123044.4037985-3-razor@blackwall.org>
 <DNI7Q9JEWZ0N.2N99E4SQKRC0C@gmail.com>
 <d531f323-f2b3-4f7a-8fc8-579b433bb745@blackwall.org>
 <ae4fe65c-5c7f-4165-934a-93243ed16d7b@blackwall.org>
 <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
From: Nikolay Aleksandrov <razor@blackwall.org>
In-Reply-To: <DNIXKCSQJXEM.289WHLVGSEZWD@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/12/2026 19:29, Alexei Starovoitov wrote:
> On Sat, Dec 12, 2026 at 05:05 AM Nikolay Aleksandrov <razor@blackwall.org> wrote:
>> The series conflicts textually with Jakub's XDP propagate changes in net-next
>> (63e4bfec2cd7, 390095fe5405, f564749b3b26), 1 hunk in net/core/dev.c.
>> bpf-next will only see those commits after 7.5-rc1. I can rebase after rc1, or
>> the conflict can be resolved at merge time (to resolve: take net-next's side
>> and replace the static dev_xdp_install signature after dev_xdp_prog_id with
>> the 2 line int dev_xdp_validate signature from this set).
> 
> after rc1 would mean that it will go into another merge window.

Right

> Explain the conflict? If it's minor and we get netdev acks,
> we can carry it in bpf-next and ask Linus to resolve it during merge
> window.

IMO it's minor and pretty easy to resolve in net/core/dev.c against
63e4bfec2cd7 ("net: move dev_xdp_set_link() and dev_xdp_set_prog() up").
that commit moves the two helpers from just above dev_xdp_install whose
signature this set changes (it becomes the non-static dev_xdp_validate),
so the hunks overlap.
It is ordering only, to resolve it take the net-next side and replace its
"static int dev_xdp_install()" signature after dev_xdp_prog_id with:

   int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
                        struct netlink_ext_ack *extack, struct bpf_prog *prog)

The rest of dev.c merges cleanly, the checks that net-next moved under
if (prog) end up in dev_xdp_validate and our new dev_xdp_install follows it.


The full conflict and its resolved version below it:
static void dev_xdp_set_link(struct net_device *dev, enum bpf_xdp_mode mode,
			     struct bpf_xdp_link *link)
{
	dev->xdp_state[mode].link = link;
	dev->xdp_state[mode].prog = NULL;
}

static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
			     struct bpf_prog *prog)
{
	dev->xdp_state[mode].link = NULL;
	dev->xdp_state[mode].prog = prog;
}

<<<<<<< HEAD
int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
=======
int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf)
{
	struct bpf_prog *old_prog;
	int err;

	netdev_assert_locked_ops_compat(dev);

	if (!dev->netdev_ops->ndo_bpf)
		return -EOPNOTSUPP;

	/* setup requires extra handling, bypass those for other commands */
	if (bpf->command != XDP_SETUP_PROG)
		return dev->netdev_ops->ndo_bpf(dev, bpf);

	if (dev_xdp_has_own_prog(dev)) {
		NL_SET_ERR_MSG(bpf->extack,
			       "unable to propagate XDP to device with an XDP program of its own");
		return -EBUSY;
	}

	if (bpf->prog) {
		if (dev->cfg->hds_config == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
		    !bpf->prog->aux->xdp_has_frags) {
			NL_SET_ERR_MSG(bpf->extack,
				       "unable to propagate XDP to device using tcp-data-split");
			return -EBUSY;
		}

		if (dev_get_min_mp_channel_count(dev)) {
			NL_SET_ERR_MSG(bpf->extack,
				       "unable to propagate XDP to device using memory provider");
			return -EBUSY;
		}
	}

	err = dev->netdev_ops->ndo_bpf(dev, bpf);
	if (err)
		return err;
	if (bpf->prog)
		bpf_prog_inc(bpf->prog);

	/* Record it like a program of our own, so that everything which asks
	 * whether XDP is running here gets the right answer. @xdp_from_upper
	 * keeps the two apart where it matters. Register it with the
	 * dispatcher too, dev_xdp_uninstall() will drop it from there if this
	 * device goes away first.
	 */
	old_prog = dev_xdp_prog(dev, XDP_MODE_DRV);
	bpf_prog_change_xdp(old_prog, bpf->prog);
	dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
	dev->xdp_from_upper = !!bpf->prog;
	if (old_prog)
		bpf_prog_put(old_prog);

	return 0;
}
EXPORT_SYMBOL_GPL(netif_xdp_propagate);

u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode)
{
	struct bpf_prog *prog = dev_xdp_prog(dev, mode);

	return prog ? prog->aux->id : 0;
}

static int dev_xdp_install(struct net_device *dev, enum bpf_xdp_mode mode,
			   bpf_op_t bpf_op, struct netlink_ext_ack *extack,
			   u32 flags, struct bpf_prog *prog)
>>>>>>> 82560a7ce5dd
{
	netdev_assert_locked_ops_compat(dev);


========================
And the resolved version:
========================

static void dev_xdp_set_link(struct net_device *dev, enum bpf_xdp_mode mode,
			     struct bpf_xdp_link *link)
{
	dev->xdp_state[mode].link = link;
	dev->xdp_state[mode].prog = NULL;
}

static void dev_xdp_set_prog(struct net_device *dev, enum bpf_xdp_mode mode,
			     struct bpf_prog *prog)
{
	dev->xdp_state[mode].link = NULL;
	dev->xdp_state[mode].prog = prog;
}

int netif_xdp_propagate(struct net_device *dev, struct netdev_bpf *bpf)
{
	struct bpf_prog *old_prog;
	int err;

	netdev_assert_locked_ops_compat(dev);

	if (!dev->netdev_ops->ndo_bpf)
		return -EOPNOTSUPP;

	/* setup requires extra handling, bypass those for other commands */
	if (bpf->command != XDP_SETUP_PROG)
		return dev->netdev_ops->ndo_bpf(dev, bpf);

	if (dev_xdp_has_own_prog(dev)) {
		NL_SET_ERR_MSG(bpf->extack,
			       "unable to propagate XDP to device with an XDP program of its own");
		return -EBUSY;
	}

	if (bpf->prog) {
		if (dev->cfg->hds_config == ETHTOOL_TCP_DATA_SPLIT_ENABLED &&
		    !bpf->prog->aux->xdp_has_frags) {
			NL_SET_ERR_MSG(bpf->extack,
				       "unable to propagate XDP to device using tcp-data-split");
			return -EBUSY;
		}

		if (dev_get_min_mp_channel_count(dev)) {
			NL_SET_ERR_MSG(bpf->extack,
				       "unable to propagate XDP to device using memory provider");
			return -EBUSY;
		}
	}

	err = dev->netdev_ops->ndo_bpf(dev, bpf);
	if (err)
		return err;
	if (bpf->prog)
		bpf_prog_inc(bpf->prog);

	/* Record it like a program of our own, so that everything which asks
	 * whether XDP is running here gets the right answer. @xdp_from_upper
	 * keeps the two apart where it matters. Register it with the
	 * dispatcher too, dev_xdp_uninstall() will drop it from there if this
	 * device goes away first.
	 */
	old_prog = dev_xdp_prog(dev, XDP_MODE_DRV);
	bpf_prog_change_xdp(old_prog, bpf->prog);
	dev_xdp_set_prog(dev, XDP_MODE_DRV, bpf->prog);
	dev->xdp_from_upper = !!bpf->prog;
	if (old_prog)
		bpf_prog_put(old_prog);

	return 0;
}
EXPORT_SYMBOL_GPL(netif_xdp_propagate);

u32 dev_xdp_prog_id(struct net_device *dev, enum bpf_xdp_mode mode)
{
	struct bpf_prog *prog = dev_xdp_prog(dev, mode);

	return prog ? prog->aux->id : 0;
}

int dev_xdp_validate(struct net_device *dev, enum bpf_xdp_mode mode,
		     struct netlink_ext_ack *extack, struct bpf_prog *prog)
{
	netdev_assert_locked_ops_compat(dev);

