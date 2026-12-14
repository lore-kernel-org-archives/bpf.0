Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797290495;
	b=fprBbK+APaYEUi90QYUnZ6OXoxqL1CbscANr2BElL51ZXRpW/d7fTr/dN0yXa+79q+WE
	 zijFvf17NQZt2FDtw3LuMaYbzINOgi4powMIGnIPKv/zjl0/SkyiGaqiwB4KJk8u/Hdu4
	 v/jhDoWewFuGkpupg8zriRcqjbTJl0Aj02ZrwmzovIgbf8TJ0LnlLIG779+F7Ufvw1C4Q
	 3me2HlMDzyC74GI4IGhAM4/VUcKWSZLLcBIUaLGkfVkfJE0F2kbmTKlhIQew6a7aDpDWK
	 zhSUrog2dCmSQ6EQBfw2mjimq4IDe5kFXLfdWvPhsANk6CqQRF2DrfY+gw+WbwhbICA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797290495;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+9daq+D6kUfBjb7A/uDTMOQ3PY03UtpIaYwC/elKLRQ=;
	b=J1J84bFE4apep8YpoX/0Ek8pVzm4iueKKJ0kjZkjm2C80kPc1vIpN2pCLq+YJeUCDFob
	 SOtW3cj4BMvmIO7csVH+K5XEWEPHulB1wcy2Vmmzc1uflZUUZt045Sg8YFotRPGJN8byC
	 homjV4sxXfmkqDRCeRXtV1pbCM13x4cYS/jqLhRH99/cYQRMoJH390z5eyTauf7mfSIP9
	 UQUVUXZ1KQQNB28nRuEnW7JxXifM75s278F/1FSqL6rt23Wa98Y3wyIUC5hZeu1MXkszz
	 Pwn7n83mI0M2sHeQFn/KAwfL8ZvaopJiAaA3LcSfiyGtKk8p6qZPxIhkyYqvun9Cuxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAmbFjJl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EAD5606A321;
	Mon, 14 Dec 2026 23:21:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LAmbFjJl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D8081F01568;
	Mon, 14 Dec 2026 23:21:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797290495;
	bh=+9daq+D6kUfBjb7A/uDTMOQ3PY03UtpIaYwC/elKLRQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LAmbFjJlQaDde3LybVwVQMBfherwqXZcv7VcRRAczcSOFmNjb+Kx/Xt/5RSf6DCKJ
	 dO5wYHuddsvUYgfn44fXfVQUZWYzniRtzpa7Vl+K1NZWq3/0wo0j1vfRpMog0MFGiy
	 jHzzf82Snw/2jwqsWDvcfxHn5LykYfF/FGbjL/xkq+8xuBIHQwrvBFJ78sBdO4bwrd
	 +JysoYzAuUIobeWi1KHP0DPTw43xLQQbTIvbrHrHky1NTVs/BbL956xFOZaT3d4/98
	 EqPjTxeZl8Qad/GyUl/PlpnmFanIFYNHyqhX/DJaKdUHd9RHQuBIhX7KbOJjqH8d3Z
	 tfZDKYYNyCcYA==
Subject: Re: [PATCH net-next v4 07/13] libbpf: Add __tx_extra_headroom() macro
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
Date: Mon, 14 Dec 2026 23:21:31 +0000
Message-ID: <179729049122.3136.12605539738974555846@kernel.org>
In-Reply-To: <634b8c2dc142d585b868f8b96ec5aa803899ce10.1796916434.git.tianyi@cloudflare.com>
References: <634b8c2dc142d585b868f8b96ec5aa803899ce10.1796916434.git.tianyi@cloudflare.com>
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

- [Low] In tools/lib/bpf/bpf_helpers.h, __tx_extra_headroom(bytes) is
  defined as `__attribute__((btf_decl_tag("tx_extra_headroom:"…

--

libbpf: Add __tx_extra_headroom() macro

This adds a __tx_extra_headroom() macro to bpf_helpers.h. The macro emits
the "tx_extra_headroom:<bytes>" BTF decl tag for tcx egress programs. It
also mentions the macro in Documentation/networking/netdevices.rst.

> diff --git a/Documentation/networking/netdevices.rst b/Documentation/networking/netdevices.rst
> index c44e380b7e1b1..2c886d5d43937 100644
> --- a/Documentation/networking/netdevices.rst
> +++ b/Documentation/networking/netdevices.rst
> @@ -490,6 +490,8 @@ main function. The value is a decimal number of bytes:
>    __attribute__((btf_decl_tag("tx_extra_headroom:64")))
>    int prog(struct __sk_buff *skb)
>  
> +libbpf provides ``__tx_extra_headroom(64)`` for this tag.
> +

[ ... ]

> diff --git a/tools/lib/bpf/bpf_helpers.h b/tools/lib/bpf/bpf_helpers.h
> index 9d160b5b9c0ee..c31a8837ac5ec 100644
> --- a/tools/lib/bpf/bpf_helpers.h
> +++ b/tools/lib/bpf/bpf_helpers.h
> @@ -217,6 +217,8 @@ enum libbpf_tristate {
>  #define __arg_trusted __attribute((btf_decl_tag("arg:trusted")))
>  #define __arg_untrusted __attribute((btf_decl_tag("arg:untrusted")))
>  #define __arg_arena __attribute((btf_decl_tag("arg:arena")))
> +#define __tx_extra_headroom(bytes) \
> +	__attribute__((btf_decl_tag("tx_extra_headroom:" #bytes)))

[Severity: Low]
The single # stringifies the argument exactly as written, without macro
expansion. Is it intended that a named constant can't be used here?

For example, with "#define ENCAP_LEN 64", the call
__tx_extra_headroom(ENCAP_LEN) emits "tx_extra_headroom:ENCAP_LEN". The
same happens with 64U, 0x40 or sizeof(struct iphdr) + 8. Each of these
compiles cleanly, and then the program fails to load in
bpf_find_tx_extra_headroom():

kernel/bpf/verifier.c:bpf_find_tx_extra_headroom() {
    ...
	if (!isdigit(*value) || kstrtou16(value, 10, &headroom) ||
	    headroom > NETDEV_TX_EXTRA_HEADROOM_MAX) {
		verbose(env, "invalid tx_extra_headroom tag '%s'\n", value);
		return -EINVAL;
	}
    ...
}

The series' own selftest runs into this. It defines PUSH_LEN 20 and
PUSH_LONG_LEN 102 in tools/testing/selftests/net/tx_extra_headroom.bpf.c,
but it still has to spell out the literals:

__tx_extra_headroom(20)
int push_tagged(struct __sk_buff *skb)
{
	return push(skb, PUSH_LEN);
}

Would a two-level stringify work better here? It would allow
__tx_extra_headroom(PUSH_LEN).

If the literal-only behaviour is meant to stay, could it be documented?
At the moment only the commit message says "The argument goes into the
tag as written". There is no comment next to the macro, and the new line
in netdevices.rst does not mention that the argument must be a literal
decimal token.

>  
>  #ifndef ___bpf_concat
>  #define ___bpf_concat(a, b) a ## b

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/cover.1796916434.git.tianyi%40cloudflare.com
