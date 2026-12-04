Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.23
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374889;
	b=aAPXt9yFmJbvXVYDz2IW3/wNN3nMsX0IGfGA3vsigfkYzQf2kiW41CTz6R1xtbaCTqUS
	 EbIjA73ZHXK34Zx3jgFOt+Jo4KAYbsOUBk5vXsd1YaDCQubCbC2HR/w25eJI5Z9qbm25U
	 88jjvux26kHytXAGNCHzS/h/bZueUcX4wsQcH3GV4C2LV33kNKHKwIh4JCnxHPFi6Rxsz
	 61OT0jQNg5slUevw2epzoAHLZKLAIvYGK7BMf0iTD43iencSSJINDOKsWsr2IhYEP4Hhv
	 khBqgY0YUzUaOR1sokdkahumKIRNHa6hcUZD4UOc5kW9YsWi2R0z1rMyC6owb/ri5sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374889;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=7A4T3857fPONbZ+5KJE3vlBGzREwMq/fmlT9avknt/Q=;
	b=LuJs55Ayj2hKOGC7qCGNiXE5J0WHZfwxYLYqVqx04Cpms2hCeprX+NITop9Uv/5FbUTp
	 N5ZDk7ItB6ork4jYG9IE3GQ4gIFfd997yMozn9y5bq1aHdxiBsE3OrUutaNzUI+8nkP6x
	 /buqmbq5hZ57TctQ7yAunsQme7xiAQRadvUJ/bk+AB8hp+LZ4jAEP5zNLcBfW7WW5PasW
	 azVtPHOe6uC3RC5Sx05uM3za36XJPxfvI/peFsfCG6r6WekPHB2cfSKiVieD9pz4MCQmP
	 Bf6yHSyuNJ5txiEopS1GvdmRhJKgmmtzRxWCtivvVSAmNKlR94CRcDW65U0psQl8otg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=1g4.org;
	spf=pass smtp.mailfrom=1g4.org;
	dkim=pass header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=AwM8FLE1;
	arc=none smtp.remote-ip=185.70.43.23
Received: from mail-4323.protonmail.ch (mail-4323.protonmail.ch [185.70.43.23])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B32E606A69E;
	Fri,  4 Dec 2026 09:01:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B32E606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=1g4.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=1g4.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=1g4.org header.i=@1g4.org header.a=rsa-sha256 header.s=protonmail header.b=AwM8FLE1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=1g4.org;
	s=protonmail; t=1796374887; x=1796634087;
	bh=7A4T3857fPONbZ+5KJE3vlBGzREwMq/fmlT9avknt/Q=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=AwM8FLE1OrD05xugeHNMFji43L4zpjentAjNhT452PoXKlliXx0C2yKX173Utzetj
	 XQ6m++OzeGV96miQ7KeWP70lqvlwdI5SdNlCG/b7J7MQMew6YoSw3IhDKyM+QYxiMS
	 9VOXnYLv0J6dzMzxP/ZTDZDTVpGzqgUdAC48L1uA9XtAPbzAq7O5hLEzcCqFcbJVYK
	 E+Ob9WH4YNcy/XysQD3iSn6fnAPWmBRv9DusaTzcUk/dNApU2Bf3KFl6p/GohDgvbQ
	 bl2OrQWypzecjlOCmerrFVOnhj7R29x6An2m64t3iyKK1HwZHmeVh+84DJtFmvnow6
	 kJ33Zatx+N/Wg==
Date: Fri, 04 Dec 2026 09:01:23 +0000
To: bpf@vger.kernel.org
From: Paul Moses <p@1g4.org>
Cc: netdev@vger.kernel.org, ast@kernel.org, daniel@iogearbox.net, martin.lau@linux.dev, edumazet@kernel.org, ncardwell@google.com, kuniyu@google.com, jiayuan.chen@linux.dev, Paul Moses <p@1g4.org>, stable@vger.kernel.org
Subject: [PATCH bpf v2 3/3] bpf: check and set TCP congestion control from the same name
Message-ID: <0d264c383def17983f1c1cef02af7e16c064a884.1796374535.git.p@1g4.org>
In-Reply-To: <cover.1796374535.git.p@1g4.org>
References: <cover.1796374535.git.p@1g4.org>
Feedback-ID: 8253658:user:proton
X-Pm-Message-ID: 94cf2617982115d2c186d1e18e915ae73340cb4b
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
--=20
2.56.0.lol.gf7de81456940


