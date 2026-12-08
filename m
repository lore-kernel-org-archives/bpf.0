Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736256;
	b=mm1qFRvVpGwUsaWiATo3XSGJ6eQv+bQAMRPTCB8ZFiYy5zVtzfdmqyHUAt9pvlhQFnax
	 xnDZLHZmNFQoHWR5GuwSqailGiIZpkbJjIyu1NoRbrlK260hF4D6jkJ85XUQR0O19NhbM
	 irxPvGcbcuM44b45P+wN4iQ+k3cvzNjAHPUll7wHCu6d7BeZYBcYm+xnBfTgUWZJWVyo+
	 pK6o/raMwfL3R8tI6qqD8whxri0/PauUZT+VPDfvWfRbYeL2/bO5Ry6Y9gIwhbiAczOsr
	 7F91MDLb4WIaaNbUFhcRWlvEn+n87T59LFCwlIZUcW5tMRVpLoHMQkpMgeZuoO935Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736256;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=a9CC1iecBC3LWcpZTlNi5hGF03WX2bJFSlDnSuYp198=;
	b=kV95rHEr6u6djJu7HKMWSpPsqERHYaOi0ruqTlbaC33Vd1uqwgdnxMqYs9AEw3GwcDzk
	 jGTklfIXee3yXtAVwh1PfO4ZBF2h55P+w+cd+u06wnAXgmmWNGYEjrJn+b6Kx+MPB2a0R
	 vYVU5FCxs0Y26WfnbDPd6tXJdC6zZtndLQfEB3A7uvlf1h5imwvSCEn44MAU/B8QCodA7
	 xhbubEV9m7y+xgqS6/exUtWyvDTOPBxVSDSFJAJPbb5fZa2nXnSJxnuuHYX7fHcwg9jYn
	 ZxmGMlP6aAijDciTvtLwAQGLyRYVTNiSEbzINeVXeJXKsILJlwC9odWRZgxKPgxZREw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=FvCVax86;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 360AF606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 13:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 360AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=FvCVax86
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796736252; bh=a9CC1iecBC3LWcpZTlNi5hGF03WX2bJFSlDnSuYp198=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=FvCVax86R8lKop0JTwLbWfACLQt1f3Pf7vAxJCWYdrqdIJCR1qy4yoU111G0mt1Wr
	 WsHGduOCgjtwFe46N5ft0AQ3omjcOsodYZ9H5fXmANYHRU526xMft7nqucKPnwwGzt
	 UPJOfyahdjsaOUZ/G45755pTbVOtDrJJjBz+s3KVYkfQyQToaPf08v4YHWBsG1tMh4
	 2N2l0OJheOQprXOGte1zMZ3Ly8Qk8H3yXqGcPx9kWcrRK1y3enT+L33cqhyiu7iom+
	 RHxqysAZZ2b+gnsXqESTi4M7jZ1/IiGZYtNj/wGLHBX3B5t7KXebglqZYBlOEROevn
	 2EH1l3hhQENqA==
From: Toke =?utf-8?Q?H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Cc: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann
 <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>, Eduard
 Zingerman <eddyz87@gmail.com>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai
 <ihor.solodrai@linux.dev>, John Fastabend <john.fastabend@gmail.com>,
 bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next v5 3/6] libbpf: Move bpf_object_prepare_token()
 to object creation
In-Reply-To: <CAEf4Bzbtp4zWOUevXkMP+OfWt-BAax1z4d-2cWo4p+zTtKDMNA@mail.gmail.com>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
 <20261130-bpf-relax-get-next-id-v5-3-0a5507bc4d6e@toke.dk>
 <CAEf4Bzbtp4zWOUevXkMP+OfWt-BAax1z4d-2cWo4p+zTtKDMNA@mail.gmail.com>
Date: Tue, 08 Dec 2026 14:24:12 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <871p7rucqr.fsf@toke.dk>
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

Andrii Nakryiko <andrii.nakryiko@gmail.com> writes:

> On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen =
<toke@toke.dk> wrote:
>>
>> Move the automatic acquisition of a bpf_token from object prepare time
>> to object creation time. This ensures that the token is available for
>
> not a big fan of this, tbh. open phase shouldn't try to get privileges
> and stuff. token isn't needed during open, it's only either prepare
> step or setting target that needs permissions, so maybe let's make
> bpf_object_prepare_token() lazily load and set token on bpf_object,
> whichever happens first?

Sure, that works, will update :)

-Toke
