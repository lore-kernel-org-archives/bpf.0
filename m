Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752736;
	b=gPjcii8Bh8MXByVWhegnKVkWr0bpxK9MOwFUULwbB+wozDj49t8BURUYWPs5xlSfPQ2Y
	 11uBV8GzCOuxjO9eV4F74EAzHmmpG85fA79mWv7wTfnZhDaLfkMId8MvPyXWd7u44ZBdr
	 JLGdVNwljd3N9DggY1miCHyzgjZE1PWO5P3uzU5rj02f3zT/SeMPunN6pMTRewmQ78MuQ
	 d74sd5OcXVK/WzVoN21lVNTGarQ7Tyq7ROHarCNY85BSWSk4Bt5CVUTTw7svVtFj1kRFj
	 Wwf5M+Jade6jyAteWio2SHPTu1NZ+IaF15OGMN+Giw3PRo5gXU8FudFT1vwt+1V1rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752736;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=S2Oee4r0Dng+LEQ/8xOmQkaANhXQcr9yKb/8m3wdRYE=;
	b=iLjrgPGisV+QfIdj3YSdKlC9BwyoOZTh53PEBv9lngLKB8EZAo4WbzHwOtUOZcxbfMHx
	 jPShnyyVxA5BPvRN9oUdtX9I59YBDwsfOnoigw3X/5iDZma6jqYTmAi0BoBsTiW2iPD+n
	 ad5LkL8SXTsTZkxev9lQdD4vtWwm29HRp0VNIh/YueQjtGm+yVX1kjryQcA84k8adxrDJ
	 OBFivrv4YYM3nijOXlj7igkEVCuHD+xa9Kzw1kCsRsxqdBJYMIw4iY3w+NSEdUBJNCWDG
	 du0TM8VN2aY+B5dCa5EGHbHonJhlgoWC70y48zAN68XRxfuwHrk8OZy+hJNUiq1kDyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=C8GJbQ1Z;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9261960A383F
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 17:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9261960A383F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=C8GJbQ1Z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796752727; bh=6pNYYh/6Pmw+15Rjxn5tLGCsltvOaDFG8RTszb97lL8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=C8GJbQ1Z6PPuRla1LHZl5j83smDkAn9XHTYfUrMbHb6yz1UGKVNhFXXZSjtwTBV8h
	 fbtwDjvcpL9fW1l0WQxMMAJ67EUDdz7Bgy0OV80EO96p/4X+vVP1udjp037Cz1D3kn
	 UTjnm9rHJYdeqh7Qo96ByaR1dpVi/8EufZ2OlkeObWnJmNJNQNcZ6BWZU059fHj0DO
	 lsIWH4Kt5cHeuwSXaYPohBGgUSqcbuBT9X7SbqIHoAw28PqTO8j8w60y+Ok7k6D/qH
	 DZfbLa+xpv1oLklU+GlEl26Vw3a/tV5BHgYbXIa734Uy+Ro+mJbHQWUC1QRQqzFeBg
	 5tF1eYQimLYnw==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>
Cc: bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v6 3/6] libbpf: Call bpf_object_prepare_token()
 when setting attach target
In-Reply-To: <DNFILSFIJVI7.2YSA9OX3H05J3@gmail.com>
References: <20261208-bpf-relax-get-next-id-v6-0-e021465980af@toke.dk>
 <20261208-bpf-relax-get-next-id-v6-3-e021465980af@toke.dk>
 <DNFILSFIJVI7.2YSA9OX3H05J3@gmail.com>
Date: Tue, 08 Dec 2026 18:58:46 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <87y09zslgp.fsf@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

"Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:

> On Tue, Dec 08, 2026 at 05:59 AM Toke H=C3=B8iland-J=C3=B8rgensen <toke@t=
oke.dk> wrote:
>> To avoid the move re-instating the token fd into a generated loader,
>> clear the token fd in bpf_object__gen_loader() if it has been set.
>
> v5 leftovers? Nothing moves in v6.
> The hunk in bpf_object__gen_loader() matters in one case only:
> bpf_program__set_attach_target() runs before bpf_object__gen_loader().

I did update the commit message, and was alluding to exactly that case
in the text (or trying to; poorly, as it turns out). Will reword to make
this clearer.

>> +	err =3D bpf_object_prepare_token(prog->obj);
>> +	if (err)
>> +		return err;
>
> This should be
> 	return libbpf_err(err);

Ah damn, will fix.

> Other these minor nits the series look good to me.
> Ack.
>
> I'm assuming Andrii will take another look and land.

Cool, thanks! Will fix the nits and repost.

-Toke
