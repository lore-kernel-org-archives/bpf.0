Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797463341;
	b=LxqTBJIRkOKBHB9p68JeOBwrsnMJc8FAdOoxeRQj+v1fliSmzfqk50uR12MAKbdmRG2T
	 Q06Gs249uOsbGopuf2C/s7oX5XR5GXxDyAgD1OORhVDj2i41VjU2fo51mmOq7uwFFPcmn
	 SFykxu5UkJt7TTB/wkqpf/HwOXzHTdLRJoFHCE3d1QvOa9tsvJmmqjSN+UER3I10hcmrq
	 FVOs/oLc4no9dXcZ+myakvk6ApQnDZNOkbEsqPEXK6l5Pvsqz0qQo8EtcMeXOb3hcksrc
	 aVuqEOJxTJ4dHoo1ECsyxSXAEKlaMgWhmgdcEKN8bJ01nMqmyc6YOTI3wxnAA9RJM4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797463341;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ZDRdUIeR95sLbgax6eVzehimaV3zJqN/LEYkArMuLTg=;
	b=WnsXTxBXcydJSL7vVWvjtAjaiWqDc3mMLpZn1dQ/shcMTOmBgKT/PO/283i7fuSQt5Tt
	 bh8Numw7cFW+0RVm14uiMqCPIfCbpBeqnsFJ6TXar7JUb0K7wExDK5qGfpq0nAP1gCZvM
	 SmgfIMU+reti1WD23kdYUm3GmsztCt8SQ2CTTleu8S2HaerhT2RXLTEtFJ+yUx4GY5tyi
	 ukC5lbpXXgVXBTNULElUadqVYJephNoDYaoKFU/wySrKFx4BrM+XAGATx9AcNwopugt2H
	 yc+30vTFASRUx1mlrSI3cXKn4lQuQeHLQwO6a4MzNKBDzt5mfxzLanZJbv1YWDAwhXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj2DaYjw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 958BD606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 23:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vj2DaYjw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 46DC01F00936;
	Wed, 16 Dec 2026 23:22:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797463341;
	bh=ZDRdUIeR95sLbgax6eVzehimaV3zJqN/LEYkArMuLTg=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Vj2DaYjwhUBq/RywhPEeQ1PfQo45ehKp8tpbDkHc9HSXFva5bTxBKX9RPkVyydPg7
	 WC7cjcrzlP5yw9CxSD/DKTGozzX8B4nXgzIh+pj6JpfEN9sYb/LPM0x4c9IBSQWYsx
	 T3zjAluZq3lgt02xmUtT1fDVFBILLAhNYFUE4Q9FVPjK09VmbKwg3KUX0StYq3aIT3
	 p42/hzFKqO3OrIeYsBllk6s7OclgicGg86gny4MP3/dcmdGW6OXTVGzf/74TyHAu31
	 HhEdAyajhEj6snOeX3TUz47HXdQrKwMOu1jaC18vKead4G3mSnMvp/d+i14IAqq6id
	 EytKiJNjQtZdA==
Content-Type: multipart/mixed; boundary="===============1126442721994107191=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <1083f150b335ef637671d22d3fad0afc6207ccc103c6b4d150714ded87859378@mail.kernel.org>
In-Reply-To: <20261216223623.1795514-2-vineet.gupta@linux.dev>
References: <20261216223623.1795514-2-vineet.gupta@linux.dev>
Subject: Re: [PATCH bpf-next v2 1/3] libbpf: Set map-in-map slots after all maps are created
From: bot+bpf-ci@kernel.org
To: vineet.gupta@linux.dev,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,andrey.grodzovsky@crowdstrike.com,jemarch@gnu.org,david.faust@oss.qualcomm.com,vineet.gupta@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 23:22:19 +0000 (UTC)

--===============1126442721994107191==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> libbpf: Set map-in-map slots after all maps are created

TL;DR: Nit only: the error path in bpf_object__create_maps() uses a convoluted
nested ternary to pick maps to close, though bpf_object_unload() may already
close them all, so the loop could be simplified or dropped.

> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
> --- a/tools/lib/bpf/libbpf.c
> +++ b/tools/lib/bpf/libbpf.c

[ ... ]

> @@ -5985,8 +5999,17 @@ bpf_object__create_maps(struct bpf_object *obj)
>  err_out:
>  	pr_warn("map '%s': failed to create: %s\n", map->name, errstr(err));
>  	pr_perm_msg(err);
> -	for (j = 0; j < i; j++)
> -		zclose(obj->maps[j].fd);
> +	/*
> +	 * Close the maps gone over so far. The first round has done the maps
> +	 * before maps[i] that have no static slots, the second one every map
> +	 * without static slots and every map before maps[i].
> +	 */
> +	for (j = 0; j < obj->nr_maps; j++) {
> +		bool slots = map_has_static_slots(&obj->maps[j]);
> +
> +		if (k < obj->nr_maps ? j < i && !slots : j < i || !slots)
> +			zclose(obj->maps[j].fd);
> +	}
>  	return err;
>  }

This isn't a bug, but since bpf_object_unload() in bpf_object_prepare()
already closes every obj->maps[].fd when bpf_object__create_maps() fails,
could this loop just close all the maps, or be dropped?

The nested ternary and the four-line comment are needed only to pick out
which maps were already handled, and it also relies on init_map_in_map_slots()
having reset init_slots_sz so that maps[i] is treated correctly in the
second round.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49925732283
--===============1126442721994107191==--
