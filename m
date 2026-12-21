Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895779;
	b=i5De/aJPbY2uSYU7I2VAPchNnX83qQWDQI7FJPb5ySuTXydXyUuyHiQtbt89iL46a/Mm
	 e1UASLXBnHTz9szdPpZr0aeLfoxzc5Lye2zBfdV3gWwzn544tmx7N3y9/KqqB3F8uM2v2
	 uS7FLIGgE+jvoFwJkd47EwMeOOF/oBdq6pBBeDwaaisxLzACQFZfSyDhs1gusdiVi8hEg
	 f92MWsQKQ9FaGjp679mhx4Awo3GQo+67JNYK4cV5GAddQNfoJ4HUW5EgDEMYQ+aqxZmr3
	 DA8EKP6tXsVYNnr5Rsz0FLdj7WbBmck0ZvUWSDS+ZuZVNBpVVhGxSZj+x8bHjIe7G4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=myi27BBCMOHbtSzxbcGKseNgoR6Ipt1RYYhACHbfBPs=;
	b=dVL/fIiyLooQOvxDQli99UFU6divSxI8NmujPswUBe6+LSsO1ZX8xvu0m4ByBCbkX7CN
	 m9Xbju2tcIevGVqg3tz1oFLPNQm4Yn+8t0/CWpOUxvnhqQPXAfb0Iskc5SSJj9UE2i+7Z
	 WqOfSrU12r5ZrhMtcLe4HLKbAHKLoRiB7r9VyMSCNicUR0GjrjwzsHxA2/IsT+dvufgaZ
	 iM5czrZ0ZBhfnQuA13b+40kC9rJJ5x5BGJVxlz0By2YHZjFdFeZQIH24zsUaVyNnqKXR6
	 0Ch8zhxrmUS1GtgNymVbIZRV6qoeGL1mal76kO1ffDxoM5fdaGSpFMQYEAPwWnRLwxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgGFYWO5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE4E8606A333
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:29:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jgGFYWO5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C8721F000DA;
	Mon, 21 Dec 2026 23:29:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895778;
	bh=myi27BBCMOHbtSzxbcGKseNgoR6Ipt1RYYhACHbfBPs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jgGFYWO5czILGNb0xN6wCZzEsaUADOZuwWx0WIrisc+JRSzn6ubiBTaslbyuAkO1J
	 aE2vLUVwlN1R9mO3VqI/zztK5Y0QX5W6fasj6dsgCBS0Apo9SHRmo856hl87aJMJW5
	 XkIiI3/eU4RSpwMkBLpObR4ByCSyJhVQ19NSFZI6zWVljkrq/ojTqRDJlfzSSNKlj+
	 MXfmlIugxYSfZLRbJW42hGRKIuCr6cgb7hXEN3vwYE/TCyn3Y+b0UDkPZZNZ8dSaYs
	 jCJ/owB0WYx7+nioQc3Gza7uGGamHLEs9IoBsgeDqSkFJA/TbkyqOaXiufmcz84ZuJ
	 iQ7rA21vryeFA==
Message-ID: <sashiko-outbox-283485@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/6] bpf: Give ranges to __sk_buff fields read
 from narrower fields
Reply-To: sashiko-reviews@lists.linux.dev
To: "Swarn Priya" <priya13swarn@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261221231643.4148390-4-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
 <20261221231643.4148390-4-priya13swarn@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 23:29:35 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf: bpf_skb_field_max() returns unshifted PKT_TYPE_MAX on
  big-endian
- [Low] bpf: multi-line comment above bpf_skb_field_max() violates BPF
  style
--

commit 7e34e72f7a371c3d59f2222418576b49e4454933
Author: Swarn Priya <priya13swarn@gmail.com>

bpf: Give ranges to __sk_buff fields read from narrower fields

This commit adds a max_value field to struct bpf_insn_access_aux so that
is_valid_access() can report an upper bound for scalar context reads, and
populates it in bpf_skb_is_valid_access() for __sk_buff fields backed by
narrower sk_buff fields.

> diff --git a/net/core/filter.c b/net/core/filter.c
> index dd154bd92097d..b655fb9094b1d 100644
> --- a/net/core/filter.c
> +++ b/net/core/filter.c
> @@ -9214,6 +9214,28 @@ lwt_seg6local_func_proto(enum bpf_func_id func_id,=
 const struct bpf_prog *prog)
>  	}
>  }
> =20
> +/* Largest value a read of a __sk_buff field gives, for the fields that
> + * bpf_convert_ctx_access() reads from narrower ones; 0 if not known.
> + * A narrow read of such a field gives no larger a value.
> + */

[Severity: Low]
BPF code uses the standard kernel multi-line comment style with the opening
/* on its own line, including in net/core/filter.c.

> +static u32 bpf_skb_field_max(int off)
> +{
> +	switch (off) {
> +	case bpf_ctx_range(struct __sk_buff, pkt_type):
> +		return PKT_TYPE_MAX;

[Severity: Medium]
Does returning PKT_TYPE_MAX set the wrong upper bound on big-endian
architectures?

In include/linux/skbuff.h, PKT_TYPE_MAX is the unshifted bitfield mask
(7 << 5), or 224, under __BIG_ENDIAN_BITFIELD, while bpf_convert_ctx_access=
()
masks with PKT_TYPE_MAX and then right-shifts by 5.

On big-endian kernels the verifier will therefore bound pkt_type to [0, 224]
instead of [0, 7], so programs indexing an 8-element table by skb->pkt_type
will still fail verification.

Returning 7 directly (or PKT_TYPE_MAX >> 5 under __BIG_ENDIAN_BITFIELD)
would give the right bound on all architectures.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221231643.4148=
390-1-priya13swarn@gmail.com?part=3D3
