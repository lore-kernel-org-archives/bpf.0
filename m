Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.145.95.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732544;
	b=rqI+SDxwTxBV1XCMCBlpKkfOIGkDRPc97rg07v9+ptwGxfxnDCrZ2cTFdmKufulk5fFC
	 wG946Z4OdwS+F3Phj2rvNGp8e08InE3N1GRHf0ajZCiTX17rjUkJM1NAxuEuNDeBGJQKg
	 rpH/uNaJIodNhkkasZQfMNdzGvLwW0kfxoRSdBLmOxz9I4fQ8viuQv39S0mq6uWrQtX5G
	 hiFeiul+J7nbDvzsUDLbSwko2AVl7NN/6CEwx4q/A5SIL8VjG0h2l4R8YWLP0mCUoxsMZ
	 T64g1m0t4blg/ggYrkUBpId3yWgw32NinvWPB5vlYgSPbam2H9B+HGE90tcLr9YCfRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732544;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:X-Clacks-Overhead:Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=cTIHKt5z29tAhLhTBDMvQWccrrIIstg/FvEMVR1VBlY=;
	b=z4vyPdGM24X4YkNBprC18q5wqQdwJMNboGM+JFXduQq4lk9mUceKYykH/9hsbsWKRVub
	 Fc23C0F4OS0QgB8SmrvIO0JmOXrAhJM9dvtTzSS5q3vnctOMHooGin2mMh05ajusQo+88
	 L84JPCy9JzQKlQnwyik6bINMwxmVn8zRSRgpCeoyuJgZZe106VNPpfo32VLb9SATjkBj3
	 I+HtUvIN+KA/5U0ft8m3vK/uWObMWhM4OulMWaAAKYNLOCX/M1hT1LvGTannqQq/Dg/2B
	 xWsuf00qZsW9MTjKzMLLTyQXH4D24wolslMMsybTCfnnnKrPe27LWccfRAbuyRWQnkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=toke.dk;
	spf=pass smtp.mailfrom=toke.dk;
	dkim=pass header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pxCEGaRW;
	arc=none smtp.remote-ip=45.145.95.4
Received: from mail.toke.dk (mail.toke.dk [45.145.95.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85D54606A31D
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 12:22:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85D54606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=toke.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=toke.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=toke.dk header.i=@toke.dk header.a=rsa-sha256 header.s=20161023 header.b=pxCEGaRW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=toke.dk; s=20161023;
	t=1796732541; bh=1P11tqWkVkI9wiyofMPWyJhGR8DmpE0Ucp7ctzGepvU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=pxCEGaRWjOCLUqc5s4Vr//8O/02Bqg/YcNEcyeWbz3WHGMbUvG50z5pywyj4MJ+wi
	 o1NGHyBF9i79uCHg6ZgHi7GlRVSvCe6yIJLZAjP6TglUyp9VxkCjKOtiMJlbr42NUr
	 QfVcbSoBhxNUFUkX1jscPcwOTylXWRB5970mE0rJEYFYr/0/aXjCEy4gdWUO2WQelz
	 QPsNcB1X37U+L2RuaqC/IkTA+W2xGnMM2BYqziq8T56R/U10faQfh0f10O5pj06BuC
	 7BBEd8Z5BvB2VMg+nr+sflIOoUq78EL3GgoRNGrnMEhfmjHvVonIoS8jfSXOdTb9ub
	 efcfGPS/NH7Ow==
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
Subject: Re: [PATCH bpf-next v5 4/6] libbpf: Pass in token_fd when iterating
 kernel BTF objects
In-Reply-To: <CAEf4BzbWe3=JUd2+ykuDuUHmMynGRPfegsWdMc4tH+oDS8J8bA@mail.gmail.com>
References: <20261130-bpf-relax-get-next-id-v5-0-0a5507bc4d6e@toke.dk>
 <20261130-bpf-relax-get-next-id-v5-4-0a5507bc4d6e@toke.dk>
 <CAEf4BzbWe3=JUd2+ykuDuUHmMynGRPfegsWdMc4tH+oDS8J8bA@mail.gmail.com>
Date: Tue, 08 Dec 2026 13:22:21 +0100
X-Clacks-Overhead: GNU Terry Pratchett
Message-ID: <874icot11e.fsf@toke.dk>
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
>> When loading module BTF, libbpf will iterate through the available BTF
>> IDs in the kernel and try to load them. This fails inside a user
>> namespace because of missing permissions. The kernel now supports
>> passing in a bpf_token to BPF_BTF_GET_NEXT_ID, so amend the iteration to
>> pass in a token if it exists.
>>
>> Passing in the token doesn't work on older kernels, so if we get an
>> EINVAL back when trying to iterate, we treat this as a permission error
>> and abort with a success return code, the same as on an EPERM return.
>>
>> Signed-off-by: Toke H=C3=B8iland-J=C3=B8rgensen <toke@toke.dk>
>> ---
>>  tools/lib/bpf/libbpf.c | 13 ++++++++++---
>>  1 file changed, 10 insertions(+), 3 deletions(-)
>>
>> diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
>> index 3967572ed75c..b2cadb23dced 100644
>> --- a/tools/lib/bpf/libbpf.c
>> +++ b/tools/lib/bpf/libbpf.c
>> @@ -6017,6 +6017,9 @@ static bool is_btf_mod_allowed(const struct bpf_ob=
ject *obj, const char *name)
>>
>>  static int load_module_btfs(struct bpf_object *obj)
>>  {
>> +       DECLARE_LIBBPF_OPTS(bpf_get_fd_by_id_opts, opts,
>
> use short LIBBPF_OPTS() macro please
>
>> +                           .open_flags =3D obj->token_fd ? BPF_F_TOKEN_=
FD : 0,
>> +                           .token_fd =3D obj->token_fd);
>>         struct bpf_btf_info info;
>>         struct module_btf *mod_btf;
>>         struct btf *btf;
>> @@ -6041,10 +6044,10 @@ static int load_module_btfs(struct bpf_object *o=
bj)
>>                 return 0;
>>
>>         while (true) {
>> -               err =3D bpf_btf_get_next_id(id, &id);
>> +               err =3D bpf_btf_get_next_id_opts(id, &id, &opts);
>>                 if (err && errno =3D=3D ENOENT)
>>                         return 0;
>> -               if (err && errno =3D=3D EPERM) {
>> +               if (err && (errno =3D=3D EPERM || (errno =3D=3D EINVAL &=
& opts.token_fd))) {
>
> nit: obj->token_fd, why go through opts, but also let's make this a
> separate `if (err && errno =3D=3D EINVAL && obj->token_fd)` check
>
> and hm, it feels like we should unset token_fd if we get EINVAL
> (kernel doesn't support token fd for GET_NEXT_ID) and retry again.
> I.e., we should get -EPERM to exit early anyways.

I had that in v3, but removed it at Alexei's suggestion[0]. The logic
being that if we have a token we are inside a userns, in which case the
check will fail with EPERM if we retry anyway. So why bother? Which I
think is correct?

-Toke

[0] https://lore.kernel.org/r/DN6IAUGCNHGW.1C7HQ1O3S82Q8@gmail.com
