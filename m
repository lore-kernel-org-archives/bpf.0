Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850216;
	b=K1GECS+QboTuDvTFswx2k7axTCKK+OpOLxnbtY/5cIpquFeBD2esHdyTVvwvG8vTsC+c
	 0bcAl5AxybcA1ZOCcfr/S87hIG29fDpga7YmOCuvFikESuMuM1jWwbswaTkFm6LApO6iS
	 ndp/xNB7tskavHHgpSqrByiXFBtMzlida+8hwLWBGdAFGSrlNhR5PPff9ejluBD9eiTmL
	 ty/84sKSOVkCWgzeuds4GVkDw2B0qd/7vQAFPjAFi7D/lk4+r4ljh/7UQiaN7oGSZse1J
	 or1i5iognH8DYg6yYXQrLLJt7NyL17/b9bpGrkgBO/B3f49sZwIscUpbs+s9VTK3zZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850216;
	h=DMARC-Filter:DKIM-Signature:Date:From:To:CC:Subject:In-Reply-To:
	 References:X-Clacks-Overhead:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tS0ngSd/l6npIlXS0u80YIo+FK4AePvN/THcwuU3TXg=;
	b=SBXGIsFDTA9Vmb/TmUa7Vxx+UmrIOXCrIOqofnWC2Jj5DZYRXs0qwVanaBMKCNFUkXPL
	 VRjNFF+zrE0yVGR2FY7klA2V6WgwSDN7DNCk5aq9ZKKpUPBcXB+EYS/ZxcusvuhYwwQbW
	 jqwwIeDA+5xR4AMO11LzjD5X/h8+aIgOGRCbAaE5rfH3BOZYgozd4+8epzCeyYVMLy8m0
	 aPKcMjQjEXDYyE/O+KzsMbLr5WR6+FvpOC+sO0oRY8CXkAj0UlySIa3ir6RIaf79hXhDB
	 jwLUHkUDnO36Omz3Z63Vu20MMz9oGQ7wMs0nVrZK2T37Huy8vqG0mL7OnUvP3fQDEpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=AYyEcUXa;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2204A606A31A
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 21:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2204A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=AYyEcUXa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796850206; bh=FTC2PFCo29ZzMGiXg9h6c0MXZF8Y3xAUz86/SfPXeYo=;
	h=Date:From:To:CC:Subject:In-Reply-To:References:From;
	b=AYyEcUXaxM9xV+3Uu7l9B+fIucxK8/3I6CcxgLLq34K2Z9xex6sVyCwc/V2N4R6Dr
	 ygmHxW6QrTPyukczZkkUDb3KkW8S+UoAdjWuarf7bfxn/74RNCnnKGrZoyaWUcKnbf
	 u8eLnpl3G5uDXllCfSW3P5AlDW7L3bZo6uZEELtzpl5kpDpIuGyk3oyu2FR5ATrpLR
	 /gV3PiK2v5G3SccUUgDLc1oNnKyrA7oWaPy92IGRp7Wo2EqQXM6qnzGr0+YpjQqk5e
	 I4a1Wu9g1rh28hRcXXEcOsGyCAXfjeIx8bGXkwjMQM4YUuZ/PnalAAvGiJlC+oXjnW
	 EJL39s2IJxXYA==
Date: Wed, 09 Dec 2026 22:03:26 +0100
From: =?ISO-8859-1?Q?Toke_H=F8iland-J=F8rgensen?= <toke@toke.dk>
To: Andrii Nakryiko <andrii.nakryiko@gmail.com>
CC: Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 John Fastabend <john.fastabend@gmail.com>, bpf@vger.kernel.org
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH_bpf-next_v5_4/6=5D_libbpf=3A_Pass_in?=
 =?US-ASCII?Q?_token=5Ffd_when_iterating_kernel_BTF_objects?=
In-Reply-To: <CAEf4Bza9HJDr4HBDU2FKLqmWRQcPh8-V5RSNPn1f+vZhBhuwKA@mail.gmail.com>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk> <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk> <CAEf4BzbWe3=JUd2+ykuDuUHmMynGRPfegsWdMc4tH+oDS8J8bA@mail.gmail.com> <874icot11e.fsf@toke.dk> <CAEf4Bza9HJDr4HBDU2FKLqmWRQcPh8-V5RSNPn1f+vZhBhuwKA@mail.gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <1CCCFF5D-F213-400C-911D-E407FE2F0388@toke.dk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



On 9 December 2026 19=2E47=2E08 CET, Andrii Nakryiko <andrii=2Enakryiko@gm=
ail=2Ecom> wrote:
>On Tue, Dec 8, 2026 at 4:22=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgensen <=
toke@toke=2Edk> wrote:
>>
>> Andrii Nakryiko <andrii=2Enakryiko@gmail=2Ecom> writes:
>>
>> > On Mon, Nov 30, 2026 at 3:58=E2=80=AFAM Toke H=C3=B8iland-J=C3=B8rgen=
sen <toke@toke=2Edk> wrote:
>> >>
>> >> When loading module BTF, libbpf will iterate through the available B=
TF
>> >> IDs in the kernel and try to load them=2E This fails inside a user
>> >> namespace because of missing permissions=2E The kernel now supports
>> >> passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteratio=
n to
>> >> pass in a token if it exists=2E
>> >>
>> >> Passing in the token doesn't work on older kernels, so if we get an
>> >> EINVAL back when trying to iterate, we treat this as a permission er=
ror
>> >> and abort with a success return code, the same as on an EPERM return=
=2E
>> >>
>> >> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke=2Edk>
>> >> ---
>> >>  tools/lib/bpf/libbpf=2Ec | 13 ++++++++++---
>> >>  1 file changed, 10 insertions(+), 3 deletions(-)
>> >>
>> >> diff --git a/tools/lib/bpf/libbpf=2Ec b/tools/lib/bpf/libbpf=2Ec
>> >> index 3967572ed75c=2E=2Eb2cadb23dced 100644
>> >> --- a/tools/lib/bpf/libbpf=2Ec
>> >> +++ b/tools/lib/bpf/libbpf=2Ec
>> >> @@ -6017,6 +6017,9 @@ static bool is_btf_mod_allowed(const struct bp=
f_object *obj, const char *name)
>> >>
>> >>  static int load_module_btfs(struct bpf_object *obj)
>> >>  {
>> >> +       DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
>> >
>> > use short LIBBPF_OPTS() macro please
>> >
>> >> +                           =2Eopen_flags =3D obj->token_fd ? BPF_F_=
TOKEN_FD : 0,
>> >> +                           =2Etoken_fd =3D obj->token_fd);
>> >>         struct bpf_btf_info info;
>> >>         struct module_btf *mod_btf;
>> >>         struct btf *btf;
>> >> @@ -6041,10 +6044,10 @@ static int load_module_btfs(struct bpf_objec=
t *obj)
>> >>                 return 0;
>> >>
>> >>         while (true) {
>> >> -               err =3D bpf_btf_get_next_id(id, &id);
>> >> +               err =3D bpf_btf_get_next_id_opts(id, &id, &opts);
>> >>                 if (err && errno =3D=3D ENOENT)
>> >>                         return 0;
>> >> -               if (err && errno =3D=3D EPERM) {
>> >> +               if (err && (errno =3D=3D EPERM || (errno =3D=3D EINV=
AL && opts=2Etoken_fd))) {
>> >
>> > nit: obj->token_fd, why go through opts, but also let's make this a
>> > separate `if (err && errno =3D=3D EINVAL && obj->token_fd)` check
>> >
>> > and hm, it feels like we should unset token_fd if we get EINVAL
>> > (kernel doesn't support token fd for GET_NEXT_ID) and retry again=2E
>> > I=2Ee=2E, we should get -EPERM to exit early anyways=2E
>>
>> I had that in v3, but removed it at Alexei's suggestion[0]=2E The logic
>> being that if we have a token we are inside a userns, in which case the
>> check will fail with EPERM if we retry anyway=2E So why bother? Which I
>> think is correct?
>
>"token only inside a userns" is a current restriction, it can
>eventually be lifted, why depend on such details?


But any future kernel version that does lift that will also=20
understand the token and so never hit the EINVAL branch? So
still not much use retrying here AFAICT?

-Toke
