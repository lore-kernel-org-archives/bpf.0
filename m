Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797897114;
	b=E5s82FyCEgyV/NEHXazCXMwcgbWN1VitPE3CFXdsSYus8noljN0wReooVM8QkJxpiTaB
	 MYCRX2fXlf3qWcmQ/AbHvnGFa8D0TI99DLx09zsBiiSj0b/qNfx46g5c+mS1ZO96YzERz
	 OUL8OexZuYSfR5FaE0fquq3YoLmVybFZpZxDt8knGlhdcOKBB3Kegjpn/iCkeBSKkl7SQ
	 SC+wMzuykv6dfOD4UPBva8SfXkz429QnGx6e8SlRJOwDC9CV0K7TeKQsQnvrmo4NnrgLN
	 K5a6/+MEF0cAmP7yn5bd9Nnmz+7aBfEx5wrVst0IsCdIvUn0RyR1PGuE2xqWGDfRi1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797897114;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=vdavBVtFOTyuaO+Znno+rdtwuUgoYVeD6KENiUnshAc=;
	b=ulTsXn5J9/Yfepuyb5s3PuUcTeGjcBrf6yXx69QVdgdzVo9Bv2taJuuywZYxslqSM6MP
	 Lx9ZWI+7A5OsQ4UjJtCK3Ou3xxSlRCu6Ec8/LznvnZIBRYb+wYmLubdykU3Ic/U6Myl6t
	 NG+U/ERumBzse2U68wcHIMbiMu66IX3LlYyNVowucWaYSRc7n6xNbFM/DWaf/kusNkpic
	 82ikEqBAphzxiyl4vJzEqk/bK7vIyX40D0Y8W+wNyXv5gp6O8advw5FAF0j4YN5YvOsWD
	 hqZktPuZVznn1kEjCQ3TB9N96Cl6NmVuDfTCxnLOCqwp25Yu5+nKlXxylAkaD5jOC7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOdQ3PBH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34DF1606A334;
	Mon, 21 Dec 2026 23:51:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LOdQ3PBH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 60F771F000DA;
	Mon, 21 Dec 2026 23:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797897114;
	bh=vdavBVtFOTyuaO+Znno+rdtwuUgoYVeD6KENiUnshAc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=LOdQ3PBHYOUWxPx+/AbltuZg2WEpTIU12mZpoXLKy8BXPqy1yRfdgxXQz9RXexB3I
	 tp1HPXk2+Ln9DUSLZ1FhqzAIpx3Z2A+/fKbgeWta4KH9guEYWW86xNzA04nXcKBp+y
	 q4J08gs7T1AfY3Jm54aGShMrH9jsc70QFwa9LrtznTtOUPqEjr0bJfpUksVv7h69XR
	 iVtBDPmg2L7gyoXfTIoCArAL614hfd1ZRip50ZvcamLCKqC2IPLKfmzmo27rNSGf/a
	 UQPfBfGQMFePglRZMSFoM44VSSq//E42tjyQkf4zLymfmxxpxZyEOMTJ3c1xxQAb61
	 R11cdZ4uufn/Q==
Content-Type: multipart/mixed; boundary="===============8027843625464021363=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <00bd8aa6b9de7839fcfee908e5516415c27404f037bc6223696d4f5f55c2cf33@mail.kernel.org>
In-Reply-To: <20261221231643.4148390-5-priya13swarn@gmail.com>
References: <20261221231643.4148390-5-priya13swarn@gmail.com>
Subject: Re: [PATCH bpf-next 4/6] bpf: Bound a read-only map read at a variable offset
From: bot+bpf-ci@kernel.org
To: priya13swarn@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,john.fastabend@gmail.com,sdf@fomichev.me,netdev@vger.kernel.org,davem@davemloft.net,edumazet@kernel.org,kuba@kernel.org,pabeni@redhat.com,horms@kernel.org,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon, 21 Dec 2026 23:51:51 +0000 (UTC)

--===============8027843625464021363==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Bound a read-only map read at a variable offset

TL;DR: Commit message and comment say the read-only map bounding limit is on
the number of offsets, but the code limits offset range width, so strided
tables over 256 bytes (e.g. 100 u32 entries) stay unbounded.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> +/* Most offsets a read from a read-only map at a variable offset may take
> + * for the verifier to read the value at each of them.
> + */
> +#define RDONLY_READ_MAX_OFFS 256

[ ... ]

> +	if (reg_umax(reg) - reg_umin(reg) >= RDONLY_READ_MAX_OFFS)
> +		return -ENOENT;

The commit message says "When the offset takes at most 256 values" and the
comment above RDONLY_READ_MAX_OFFS also describes a limit on the number of
offsets.  The code limits the width of the range, reg_umax(reg) -
reg_umin(reg), which is a different quantity when the offset has a stride.

For example, with:

    static const u32 t[100];
    ... t[x % 100] ...

the offset takes 100 values (tnum step 4) but spans [0, 396].
mark_rdonly_read_range() returns -ENOENT and the result stays unknown,
although the commit message suggests this case is handled.  Tables with
entries wider than one byte are only bounded while entries * size <= 256.

Could the comment and the commit message say that the limit is on the width
of the offset range?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50924760826
--===============8027843625464021363==--
