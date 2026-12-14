Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290491;
	b=pfrAB4sp5wDr2vJRR94emrVYVbaDO4Y46YqMcrbThYIBZTwpx7B5b2zHL53HEHXpxCsW
	 2qTT9kwgyS2Rtt8h6A0brJTS+WUW37Qmc3PheFpHhkRGUvMCHmqpiu43z6UMPE3nZb3/g
	 6Ml599FFsRTLImQ+FxT5V/fqUgu5kwpxJCXKlD4dVDOyAxzB8cePhMVSrX1GrMewOCZcz
	 xeKoQpiqMIP1DnY3qNgzMZ96jiKsaeJT+EgU5Bzg60wzX2h3ORJl2McJ4K3GtbhY1tyGL
	 UrxST2MFqxsP4r5GHhXk9DpREwZy7RjZ7GxyrOGQXgTP3PcsL6jOyjz4Sfgp/C4N4IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290491;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=SiklhoAML348K74Hil703EoyPxl3PNHOGqIhikc283A=;
	b=iftIk3GCjcFqlU2fv5wk3dYImueVIPlcKLLsCVpfdN+kwQmGW23mRe+6xxa5CvQ0so/5
	 TYgzt22ozWs2nwrE0vkAOG6Q/CLLTX6NVep0qvf8fEcuuhXFccXj+OLx8AXn1/P19L/eK
	 AA3jl8AqN4QoJPBh8ACZv5U7QjbPog2tgs+Tp7Eg9w7Fu4WKOB8K1LpORkTl4r+gou4//
	 ubyxHMQ/NUfddujRGRY5BFB9JjO9mF+Naw+/yLtYicXnkXSPJS2/rQnR972E70bQInyvo
	 jWDGZuAZog7rewT0Um4PMb/AG9DdWDzMxJ2K/JOOSIiE78slZtKfcOcScKyxbyzOdqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf6MKY8i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31FB4606A321;
	Mon, 14 Dec 2026 23:21:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lf6MKY8i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 230801F0156F;
	Mon, 14 Dec 2026 23:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290491;
	bh=SiklhoAML348K74Hil703EoyPxl3PNHOGqIhikc283A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Lf6MKY8ip96vJqvIizZjMJ5BQzQ54GTnMQQwySooO/ba0Vo/FOyg7m9A5T1ktaTcv
	 FfUkBo/zqbax3jVGkYfXRzMnHqrjgnsF7CN0rFKt5bme3Uu2ehrufc/HuX05JxAoiN
	 Bjn48RGB2nsPzqi903RButcfpSxcH4IN53LcJc0twN6kJqBBLiLR8ou6Gc7kshLpsX
	 Bmsf0jXm+FbLLHb4HLHSQhBFFE9YyxEY76G4sdO6jSkiLdAe3o2/pR1qECFrlsrtGJ
	 5tNZMelfvyADyuN491Kk1vUS+w2FU418KXsglfeugMzK+KTs/XFetpgAMZ30HTa6Pr
	 6k1bLRDyeWfPA==
Subject: Re: [PATCH net-next v4 06/13] bpf, tcx: Set tx_extra_headroom from a
 decl tag on egress programs
From: netdev-bot+sashiko@kernel.org
To: tianyi@cloudflare.com
Cc: netdev@vger.kernel.org, kuba@kernel.org, pabeni@redhat.com,
 edumazet@kernel.org, willemb@google.com, davem@davemloft.net,
 horms@kernel.org, dkeogh@amazon.com, hawk@kernel.org, daniel@iogearbox.net,
 dwmw2@infradead.org, dtatulea@nvidia.com, noren@nvidia.com,
 alasdair@mcwilliam.dev, willemdebruijn.kernel@gmail.com,
 maciej.fijalkowski@intel.com, sdf@fomichev.me, magnus.karlsson@intel.com,
 dsahern@kernel.org, idosch@nvidia.com, ast@kernel.org,
 john.fastabend@gmail.com, donald.hunter@gmail.com, andrew+netdev@lunn.ch,
 corbet@lwn.net, skhan@linuxfoundation.org, shuah@kernel.org,
 rdunlap@infradead.org, leitao@debian.org, ast@fiberby.net,
 danieller@nvidia.com, kuniyu@google.com, bpf@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel-team@cloudflare.com, nh-open-source@amazon.com,
 stephen@networkplumber.org, gustavoars@kernel.org, one-d-wide@protonmail.com,
 ameryhung@gmail.com, andrii@kernel.org, aroulin@nvidia.com,
 anilkaushikwireless@gmail.com, demosthenes.ra@gmail.com, eddyz87@gmail.com,
 emil@etsalapatis.com, hangbin.liu@linux.dev, ihor.solodrai@linux.dev,
 jiayuan.chen@linux.dev, jolsa@kernel.org, joe@dama.to, memxor@gmail.com,
 lirongqing@baidu.com, louis.scalbert@6wind.com, mkl@pengutronix.de,
 martin.lau@linux.dev, mkarsten@uwaterloo.ca, mattbobrowski@google.com,
 michael.bommarito@gmail.com, razor@blackwall.org, runyu.xiao@seu.edu.cn,
 song@kernel.org, linux@leemhuis.info, wang.zhan@smartx.com,
 yonghong.song@linux.dev, n0ps1edzz@gmail.com, bigeasy@linutronix.de,
 jlayton@kernel.org, tianyi.gao@linux.dev
Date: Mon, 14 Dec 2026 23:21:26 +0000
Message-ID: <179729048667.3136.13402032805728700837@kernel.org>
In-Reply-To: <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
References: <9caa82147903cad8fc443d620bd8810675fabc6a.1796916434.git.tianyi@cloudflare.com>
X-sashiko-severity: Low
Content-Type: text/plain; charset="utf-8"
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] This patch adds three fields named `tx_extra_headroom` that use
  two different units.

--

bpf, tcx: Set tx_extra_headroom from a decl tag on egress programs

This patch lets a tcx egress program declare how many bytes of headroom it
pushes, using a "tx_extra_headroom:" BTF decl tag that the verifier parses
into bpf_prog_aux. On each tcx attach, detach or replace, the tags of the
egress programs are added up, rounded up to 4 bytes, and folded into the
device's tx_extra_headroom. tcx keeps its own share in struct tcx_entry.

[ ... ]

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> index a6976776e90b6..eeb2f1a76ae61 100644
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h
> @@ -1965,6 +1965,7 @@ struct bpf_prog_aux {
>  	u64 (*bpf_exception_cb)(u64 cookie, u64 sp, u64 bp, u64, u64);
>  	u16 stack_arg_sp_adjust;
>  	u16 freplace_link_cnt; /* counts freplace links extending this prog */
> +	u16 tx_extra_headroom; /* from the "tx_extra_headroom:" decl tag */
>  #ifdef CONFIG_SECURITY
>  	void *security;
>  #endif
> diff --git a/include/net/tcx.h b/include/net/tcx.h
> index 23a61af13547b..192ebcb474e4c 100644
> --- a/include/net/tcx.h
> +++ b/include/net/tcx.h
> @@ -14,6 +14,7 @@ struct tcx_entry {
>  	struct mini_Qdisc __rcu *miniq;
>  	struct bpf_mprog_bundle bundle;
>  	u32 miniq_active;
> +	u8 tx_extra_headroom;
>  	struct rcu_head rcu;
>  };

[Severity: Low]
This isn't a bug, but could the units of these two new fields be
documented?

This patch ends up with three fields named tx_extra_headroom that use two
different units:

  bpf_prog_aux->tx_extra_headroom   bytes (the decl tag value)
  tcx_entry->tx_extra_headroom      units of 4 bytes
  net_device->tx_extra_headroom     units of 4 bytes

The net_device field's kernel-doc says "in units of 4 bytes". The later
veth patch in this series marks its own field the same way:

    u8 tx_extra_headroom; /* in units of 4 bytes */

The new tcx_entry field has no comment. The bpf_prog_aux comment does not
say bytes.

Bytes are converted to 4-byte units in only one place, and the conversion
is implicit, in tcx_set_tx_extra_headroom():

    unsigned int base = dev->tx_extra_headroom - tcx->tx_extra_headroom;
    ...
    headroom = min(DIV_ROUND_UP(headroom, 4),
                   NETDEV_TX_EXTRA_HEADROOM_MAX / 4 - base);

The base subtraction works only because the tcx_entry and net_device
fields use the same unit. The commit message expects more contributors to
dev->tx_extra_headroom. Code that mixes the byte value from prog->aux with
the 4-byte fields would be off by a factor of 4 without any warning.

Would a unit comment on both new fields help here? Another option would be
a name that includes the unit for the bpf_prog_aux one.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
