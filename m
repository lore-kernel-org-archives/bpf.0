Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732397;
	b=FRyvENOfAeY3os+v3i60JTGoHc8R71ZvSUcG+7fPQ1dz9px1W8oBC+VqgoPCPbTdI7RR
	 0pgT9qhZF0np+E3C++0J2+bhIsRS3itEadMFxFAR9rNQDHFbsKMn4kqKnmu2FOdJn707G
	 9FDFUn19/2zFOR26anreBaz0oOUrlH7Ss/gOu94MmFpBrPzVAxsZQcLekUFrE/ghHNSn4
	 Av+HM+7dBMNDVXVn7QHn8gO+H7LJ4v7GfUYkNlKom3YFbhTQKNN5GWen+BcBkklUzWxEF
	 okc9Ki6Ypz5SHMwuFII5pu5M5TwKBwCEye3l9v2H0YAvzrk0maYLyl27+SLKAl3jxRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732397;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=iu45uVrIZ88qMA0EXFVOoOnhA/5b4B06gz9v/ga52N0=;
	b=GlvDs7cBd/Elbcie5R0kLg7D6LROFjuSDZRgE32KE1/1gg+4/wR92S9gMwtf64YwYPOU
	 QHy0P5RdzLh5DiA0KW3tuuQuYXfaDh0NVW0R7ClrflQu5DNlZHsVc0ZlVP7E1F0zfl+9c
	 ytzn4EBbwPkaD1z1frvhOYBjgSTpBHSq53rBmioNEeoT5x6ngUNLLICz84gFEKbBsKfcR
	 DN7zbhnwfRwOn8D0Fj6OeeFikmQWdqSuNU7CygE/hwcr2rNEeAJnRiIP+JMrH+4NzXQJX
	 HYnvHDmiRS/xwR4P9RaJb5Sx+0sJnc9VBh4TgTIxWJ76sA2+Y99VbED7aWnFrtTO9jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=TeZGJcyB;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AEB90606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AEB90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=TeZGJcyB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796732394; bh=xWJiN76u1Ij9x5702+PnPrrQaPbqdJVgH5vbgm33pMM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=TeZGJcyBtvcXQ5f39RmroWszecqha88KKAxlvRIvFRXxaI+Ogb+yAJop25ofijKsy
	 xXAWwhMc2x4+Ci9gkeHlcCdgXqWf4qGe8uLOBS1WCFgC/dSrLcLpsWaBkCA7PAzbMF
	 vmpC8hzUueRgA1bGikKig5jSjRgPASO4mADjRTutPLqz09IUmizscbqMltRXUT6MI1
	 QXrpnsQWWEDanR1L80lrrLAv8vnyBD55tMzAGh/22h4tWBaGqXamClhMpql9GFkXGA
	 8SpoXcGyfwNT9AV1cgxJHkX4IdQ5VsMnY06Ypy5NjAMYr137a6A830UjJA1Ogxe7YH
	 oTHFzEu6ravhA==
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
Subject: Re: [PATCH bpf-next v5 2/6] libbpf: Add bpf_btf_get_next_id_opts()
 function
In-Reply-To: <CAEf4BzbgofjtFHAfPgKLTJ0mUOv7PScM2bhA8VSKqocaUgXNWg@mail.gmail.com>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
 <20261130-bpf-relax-get-next-id-v5-2-0a5507bc4d6e@toke.dk>
 <CAEf4BzbgofjtFHAfPgKLTJ0mUOv7PScM2bhA8VSKqocaUgXNWg@mail.gmail.com>
Date: Tue, 08 Dec 2026 13:19:53 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <877bhkt15i.fsf@toke.dk>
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
>> Add opts-based variants of the bpf_btf_get_next_id() function which allow
>> passing in a token fd to add to the bpf() syscall. We reuse the
>> bpf_get_fd_by_id_opts for this to mirror the kernel API.
>>
>> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
>> ---
>>  tools/lib/bpf/bpf.c      | 24 ++++++++++++++++++------
>>  tools/lib/bpf/bpf.h      |  3 +++
>>  tools/lib/bpf/libbpf.map |  1 +
>>  3 files changed, 22 insertions(+), 6 deletions(-)
>>
>> diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
>> index ad6b356cc48c..6e5329a5975c 100644
>> --- a/tools/lib/bpf/bpf.c
>> +++ b/tools/lib/bpf/bpf.c
>> @@ -1160,14 +1160,20 @@ int bpf_prog_test_run_opts(int prog_fd, struct b=
pf_test_run_opts *opts)
>>         return libbpf_err_errno(ret);
>>  }
>>
>> -static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd)
>> +static int bpf_obj_get_next_id(__u32 start_id, __u32 *next_id, int cmd,
>> +                              const struct bpf_get_fd_by_id_opts *opts)
>>  {
>> -       const size_t attr_sz =3D offsetofend(union bpf_attr, open_flags);
>> +       const size_t attr_sz =3D offsetofend(union bpf_attr, fd_by_id_to=
ken_fd);
>>         union bpf_attr attr;
>>         int err;
>>
>> +       if (!OPTS_VALID(opts, bpf_get_fd_by_id_opts))
>> +               return libbpf_err(-EINVAL);
>> +
>>         memset(&attr, 0, attr_sz);
>>         attr.start_id =3D start_id;
>> +       attr.fd_by_id_token_fd =3D OPTS_GET(opts, token_fd, 0);
>> +       attr.open_flags =3D OPTS_GET(opts, open_flags, 0);
>>
>>         err =3D sys_bpf(cmd, &attr, attr_sz);
>>         if (!err)
>> @@ -1178,22 +1184,28 @@ static int bpf_obj_get_next_id(__u32 start_id, _=
_u32 *next_id, int cmd)
>>
>>  int bpf_prog_get_next_id(__u32 start_id, __u32 *next_id)
>>  {
>> -       return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_=
ID);
>> +       return bpf_obj_get_next_id(start_id, next_id, BPF_PROG_GET_NEXT_=
ID, NULL);
>>  }
>>
>>  int bpf_map_get_next_id(__u32 start_id, __u32 *next_id)
>>  {
>> -       return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_I=
D);
>> +       return bpf_obj_get_next_id(start_id, next_id, BPF_MAP_GET_NEXT_I=
D, NULL);
>>  }
>>
>>  int bpf_btf_get_next_id(__u32 start_id, __u32 *next_id)
>>  {
>> -       return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_I=
D);
>> +       return bpf_obj_get_next_id(start_id, next_id, BPF_BTF_GET_NEXT_I=
D, NULL);
>> +}
>> +
>> +int bpf_btf_get_next_id_opts(__u32 start_id, __u32 *next_id,
>> +                            const struct bpf_get_fd_by_id_opts *opts)
>
> I'd add prog/map versions of this in the same commit to be consistent
> with non-opts. OR. Have generic bpf_get_next_id_opts() and pass
> BPF_*_GET_NEXT_ID cmd as extra argument. No particularly strong
> preference, but generic at this point is probably a bit cleaner.

Sure. I had all of them in a previous version, but removed them at
Alexei's suggestion[0]. Just doing a generic version with the type as
argument sounds better, will switch to that.

-Toke

[0] https://lore.kernel.org/r/DN6IAUGCNHGW.1C7HQ1O3S82Q8@gmail.com
