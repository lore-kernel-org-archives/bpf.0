Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884281;
	b=XH1FJmeHJAkHvhRU2EhE0aoI3w06ZeRZTHPF5U7bmgVx1rqANa64npUXl0i4S8or2RNj
	 FFmS38XImAB+03oNWMozrkxHHgbFMBgJjXE2o/bZ5EycmGlhrkGBsGHbJXwR8KrguaB7N
	 lwIAGTrE02BgeStlfUsZ/nA8aWGcr/HHjo2yvwp6yM4cu22i8x3FQcQ+DxFvBCoFCovKh
	 RxO7E3aplqnqXFfcLfR4RAeqOFtRQaD//OfdOHrZHDKahTZzt6ppZBWFNM/YctM1vdE/a
	 i89UrB2BIPdvF6ZRsdA670RybW+BC1PspWllOx8tPDyUNgO5Z3POaOi506kMDKK2BrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884281;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=hzd3Iu7FEIuI1P5mgX+6vsxMtZl88DJsEWwMfAqu7zc=;
	b=FVYzTqnmHauEL+1wULQQ/CHdubVl70sPL01pAdvjKo20TYBruSg8ndZOlrr/BzvhVS71
	 eON/FqKIvnqmi7oasE8kScTBgTGeyvGdLMApDcGoBcri2EMXPsZpMGzSW9sYNsWYeFB04
	 Turu0r+f81AVeubG0sE+XaQ/5Nta2w+EpMC9J/TQ4DsnH4DIujPGKH6CvPulE8iTsyHE0
	 6Ji9w9sFEt3MMEi3jfeallr/x9YRBcmNwu4TmmGE2lAWf9dGNHejY3WngFWKILG4ly5Cs
	 3UjCsaAF/P6CDr71XMV/5fa8fjVIQlOqgFDD6AKvkrKOe3mgsw81LBYXnEUINmwLKyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b="FLlzktQ/";
	arc=none smtp.remote-ip=79.135.106.105
Received: from mail-106105.protonmail.ch (mail-106105.protonmail.ch [79.135.106.105])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A548606A31A;
	Thu, 10 Dec 2026 06:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A548606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=FLlzktQ/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796884277; x=1797143477;
	bh=hzd3Iu7FEIuI1P5mgX+6vsxMtZl88DJsEWwMfAqu7zc=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=FLlzktQ/yJr38aE4uv2zo3dlxiTIp9Kf9/14IIMEVGpXgTVawhni+B/yPdRC3GiMc
	 PNSMY/1DTpA05YCer4gLGHjwwN83BAfO6BlTTSkunywoVvq1GXfDYgA9ENFo7CfkRI
	 /Kdo3oEalrYUR+9be4wI/AOEoBQJaZ16pwDjQWvoH/ysTKFyP9cH9tuaOoXvZN8ane
	 x5PIQDg2JwbvkrQRAswpXeGa294GvwlnMt+n+kwnOBipaQj4Tra8UKhV15gYwVHDIy
	 NF0fgDnzyeOEySa5dPVO2ZzY7LSYrIazbK4C7il8XTRK9xEoE4WRq3414voJ1WDqNf
	 tgma4UrthDTJQ==
Date: Thu, 10 Dec 2026 06:31:10 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: daniel@iogearbox.net, john.fastabend@gmail.com, sdf@fomichev.me, martin.lau@linux.dev, ast@kernel.org, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, song@kernel.org, yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev, davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, horms@kernel.org, netdev@vger.kernel.org
Subject: [PATCH bpf v3] bpf: check and set TCP congestion control from the same name
Message-ID: <20261210063056.3804754-1-p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 4745b08cf1f94240a63b6d83c79361cd21ff5b88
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

sol_tcp_sockopt_congestion() checks the name in optval and rejects
"cdg". do_tcp_setsockopt() then copies the name from optval for lookup.
If optval points into a shared BPF map, an update between the check and
the copy can select CDG even though the check passed.

Copy the name into a bounded local buffer and use that copy for both
the CDG check and the TCP_CONGESTION request. Keep the check before the
recursion guard so a request for CDG still returns -ENOTSUPP.

Fixes: eb18b49ea758 ("bpf: tcp: Allow bpf-tcp-cc to call bpf_(get|set)socko=
pt")
Cc: stable@vger.kernel.org
Signed-off-by: Paul Moses <p@1g4.org>
---
v3: Send separately from the TCP fixes; no code changes from v2.
    https://lore.kernel.org/netdev/0d264c383def17983f1c1cef02af7e16c064a884=
.1796374535.git.p@1g4.org/

CAP_BPF/CAP_PERFMON and CONFIG_TCP_CONG_CDG=3Dy are sufficient, but =3Dm wi=
th
tcp_cdg already loaded also counts. CDG doesn't need to be the default.
---
BUG: KASAN: double-free in tcp_cdg_release+0x38/0xac
---
 net/core/filter.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/core/filter.c b/net/core/filter.c
index b7d38b075ef3..87d4191339b5 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -5692,8 +5692,9 @@ static int bpf_sol_tcp_setsockopt(struct sock *sk, in=
t optname,
 static int sol_tcp_sockopt_congestion(struct sock *sk, char *optval,
 =09=09=09=09      int *optlen, bool getopt)
 {
+=09char name[TCP_CA_NAME_MAX];
 =09struct tcp_sock *tp;
-=09int ret;
+=09int len, ret;
=20
 =09if (*optlen < 2)
 =09=09return -EINVAL;
@@ -5708,11 +5709,15 @@ static int sol_tcp_sockopt_congestion(struct sock *=
sk, char *optval,
 =09=09=09=09=09 KERNEL_SOCKPTR(optlen));
 =09}
=20
+=09len =3D min_t(int, *optlen, sizeof(name) - 1);
+=09memcpy(name, optval, len);
+=09name[len] =3D '\0';
+
 =09/* "cdg" is the only cc that alloc a ptr
 =09 * in inet_csk_ca area.  The bpf-tcp-cc may
 =09 * overwrite this ptr after switching to cdg.
 =09 */
-=09if (*optlen >=3D sizeof("cdg") - 1 && !strncmp("cdg", optval, *optlen))
+=09if (!strcmp(name, "cdg"))
 =09=09return -ENOTSUPP;
=20
 =09/* It stops this looping
@@ -5737,7 +5742,7 @@ static int sol_tcp_sockopt_congestion(struct sock *sk=
, char *optval,
=20
 =09tp->bpf_chg_cc_inprogress =3D 1;
 =09ret =3D do_tcp_setsockopt(sk, SOL_TCP, TCP_CONGESTION,
-=09=09=09=09KERNEL_SOCKPTR(optval), *optlen);
+=09=09=09=09KERNEL_SOCKPTR(name), len);
 =09tp->bpf_chg_cc_inprogress =3D 0;
 =09return ret;
 }

