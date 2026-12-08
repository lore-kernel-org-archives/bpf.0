Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796696470;
	b=H1y4Zrie2N/q1k2Fgzxk/odoXi4rIR6YtDkkQwOewPYSggxPkc8cw7ElinpQCY56JHu/
	 mmZg3tY3ashhha3kEMSHQSw7GzVmdzK+rqaoKMsyDvnnxtCnzptqzGxCkY+HFgq+w1Do+
	 i4Os7fgOM0KLwJgYLBjUyw+0alKNpUw/mZvfvtaWWqpcCctJ+uHL8klcQTzdf7zHM0yjM
	 1NjYRm9/9SqDBbKVzIGwiuMnTHzBQcHpRkAt0ceQfPUEwHaURftv4hQJNH5lUD/oIx/Sr
	 10bEGabIiFCbZWYToJDMbxH5dg4+jE6bnG/AxnUrmS/zyqeSxscg3QtGbgDhxShe3Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796696470;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Q2Zm2HEANhyz6MD7MwDhzfPlxI94s1TCt92zjblrXBM=;
	b=Nig6Ttl1p0Kk2G6q8MZxjA4pjaKN3IWbpupUBvPY9+Ko38+fyQ4wFc3lGqsUKd8uDm/f
	 Ku/eHizvDiGc4hOPoyIf35kuvtjLNALfGeWi9fs/IBbqWUNBB9m0Ekl0gMqFD0nA8lOdY
	 76gufGoffvbv0+Wa1a4qE+0UzKsHNbS2txRKIjnv1f8emx/iu8QA8a9bfmXmD+HO+rBoa
	 Rk57OeW2Go7lxPacN150vkUOm7OP00ewidQ9jGPJYERt89dqKsVfbQ+4+TxUlH/TXuMAV
	 xK2FYeEY3f3RsGtQOJTgZmap73qrR/EjiCTfLz9aro+IQRzCPY0nvgs273pokwXQHfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drPALYYH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 196ED606A32D;
	Tue,  8 Dec 2026 02:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=drPALYYH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0B31F00A10;
	Tue,  8 Dec 2026 02:21:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796696469;
	bh=Q2Zm2HEANhyz6MD7MwDhzfPlxI94s1TCt92zjblrXBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=drPALYYHVTpDBQkxu8Nc4ScrNS/oNxMbeF4dmWTU5SfyFew5nIdnv4HYEPZR6OULv
	 BnkFMPPYpuav+b8Dw1SZ8WiU/QO8A77PpfQD4PUvZYsO2xPCo7xRFMV2NaegvkLdTB
	 39j6nZpLZOzhGW93fr5IgBdkxf9WXiUmFsj6yr/m7vsrWrpcGTTj5MwvhT+zDTRYWG
	 i9S7iCZVc20rUVP+I3GPcI9fu+GLM9mSUUWAJMV8vnSjyF9JqiWiSs4em/p3vegCPk
	 gUzXCOirnEC9ns/1HosOqC2pNHlqitS8wsT9nri2L2EkHDpl8ZtBhCgnINIMZfT6Yj
	 xJ+0tSvcr+TKg==
Message-ID: <sashiko-outbox-255605@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 3/6] bpf: allow var overlap in read-only data
 sections
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel
 Gomez" <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy Dunlap" <rdunlap@infradead.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
In-Reply-To: <20261208010400.2462647-4-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <20261208010400.2462647-4-stephen.s.brennan@oracle.com>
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
Date: Tue, 08 Dec 2026 02:21:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: btf_datasec_check_meta() .ro prefix misses valid
  read-only sections
--

commit 27562e8838b3826061881ea3860d88fbbc889675
Author: Stephen Brennan <stephen.s.brennan@oracle.com>

bpf: allow var overlap in read-only data sections

This patch relaxes BTF datasec verification in btf_datasec_check_meta()
to allow overlapping variables and skip the variable size-sum check when
the section name starts with ".ro".

> diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
> index 104f936e28f4f..e5debed991863 100644
> --- a/kernel/bpf/btf.c
> +++ b/kernel/bpf/btf.c

[ ... ]

> @@ -5384,6 +5385,7 @@ static s32 btf_datasec_check_meta(struct btf_verifi=
er_env *env,
>  		return -EINVAL;
>  	}
> =20
> +	is_ro =3D strncmp(btf_str_by_offset(env->btf, t->name_off), ".ro", 3) =
=3D=3D 0;
>  	btf_verifier_log_type(env, t, NULL);

[Severity: Medium]
Does matching only the ".ro" prefix miss standard read-only sections
such as .init.rodata, .ref.rodata, and .data.rel.ro?

Module linking in scripts/module.lds.S leaves .init.rodata (used by
__initconst), .ref.rodata, and .data.rel.ro* as separate sections rather
than merging them into .rodata.

When the compiler folds identical constants in one of those sections
(such as qed_mfw_ext_1g and qed_mfw_legacy_1g in
drivers/net/ethernet/qlogic/qed/qed_main.c), btf_datasec_check_meta()
returns -EINVAL and btf_parse_module() discards the module's global BTF.

Userspace BPF objects have a similar gap: libbpf treats .data.rel.ro and
.data.rel.ro.* as SEC_RODATA, so merged constants there will also fail
BPF_BTF_LOAD.

Conversely, a 3-byte ".ro" prefix also matches arbitrary writable
section names starting with ".ro", disabling overlap and size-sum checks
for them.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208010400.2462=
647-1-stephen.s.brennan@oracle.com?part=3D3
