Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797862969;
	b=3R10sA1ZfnJD6J8Mrd0Ismq3A+JNaYDaLxN+/Kpebh14EW0DLiY4bEpxQ2HkOau/+pFj
	 cMb60n8oNKmmAQP3eMbRHiu0PWCkJzBqtWI96rh/6xfsg1q8Sh6wFBTmfbcspU7hNzEuZ
	 BjEN4vWbFUvW478I85u0Z8ps51jJTSx1xsNj0EqxGcdvLdqotE3qPhOLLeBvWk3tHqxvZ
	 E80KDeKTKPc+nGTpU65sosO7T4BRcp+lNWDIAe7dibDC/ZTwGklKfITkczxNxVmme9Jf8
	 ahPdVOWxSwL/NSCt6+vqAB7P0haa0YSNOdJeccKfkzGIGu/VxM8pmemx5+2E61HGWBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797862969;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=cDz+guvw2Z58jynRPRzvhkpe0YuH9oaOLpOzK3AzzAQ=;
	b=zT3RjkKsTyHnsDrCpT7hCh9YkWrvyaoKw6qAlt4HYEc69XaP31BLCrL+zcA/vn7AqNmB
	 TQj8DxnuhZ1BA0lZVYHAjzUgRuBVYZa41KpDoJ99XQKLrUrg4gnwLor4PcfJrFgDJgDJS
	 ssGVqffMvwcm5OdvtkEI8vaFoW2W9lgQ3QLu8o4HNO0qFcXiXfgijyLTQ4mjpPpPcn0o8
	 kZXTuBCZPH+MMFHrDvNR7laCxTZGtxkmBiF3jdFqiWaY9W7Z/2f98I+EsAqG3xP6k3sJr
	 JMwKgCRHJTrbkvPWQGsWN/y19EgWhrw07vMzm2p0OSD6jxJ0ZWwkqNPQlohx4dRIALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NsM/y/dZ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B6E606A31A;
	Mon, 21 Dec 2026 14:22:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NsM/y/dZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 864311F000D9;
	Mon, 21 Dec 2026 14:22:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797862968;
	bh=cDz+guvw2Z58jynRPRzvhkpe0YuH9oaOLpOzK3AzzAQ=;
	h=Date:From:To:Cc:Subject;
	b=NsM/y/dZA9ay8fJHvxoqhpi1VIZzhBLaXfTAdPSrdiUWoF4Ss95E6MGhmk1tBAFlF
	 NRr03CzP5m6ZKuxQ4ey0K9RF6IPdoeZSGhk2+XfO7Zu8k8mgd3Jll68QX6fpI0vwPA
	 g87DAhhLJZEp1HX/dZHY8m1kEOfNngVrYlNn1tmpvmg+KRYnfkhX2FVTpAGeIr6vga
	 +SB+np/TR1euglpnVJpk1fNTGZZf6RuFQRcYIAp/x+TPgwQZalFqn+F5KX8OrL2PeD
	 mfLQoZwzNvx0m4Pe0y/NFoXs036oxaQSBx1KzA6Totr8TEorBu2V+IUNoJfr80aVfd
	 GT9JbZonHjNug==
Date: Mon, 21 Dec 2026 14:22:43 +0000
From: Mark Brown <broonie@kernel.org>
To: Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>, bpf <bpf@vger.kernel.org>,
	Networking <netdev@vger.kernel.org>
Cc: Christian Brauner <brauner@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Samuel Wu <wusamuel@google.com>
Subject: linux-next: manual merge of the bpf-next tree with the origin tree
Message-ID: <ayk2M37Gf6Z4Bo1O@sirena.org.uk>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="gX+blBuc72f5BuJk"
Content-Disposition: inline


--gX+blBuc72f5BuJk
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the bpf-next tree got a conflict in:

  include/linux/filter.h

between commit:

  be3b1d4466a6a ("bpf: Add bpf_kallsyms_query_name()")

=66rom the origin tree and commit:

  eb7f20bd44b71 ("bpf: Speed up kallsyms dumps")

=66rom the bpf-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc include/linux/filter.h
index 24368a036e180,f98b21e904d92..0000000000000
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@@ -1581,11 -1841,8 +1842,11 @@@ static inline bool bpf_jit_kallsyms_ena
  int bpf_address_lookup(unsigned long addr, unsigned long *size,
  		       unsigned long *off, char *sym);
  bool is_bpf_text_address(unsigned long addr);
- int bpf_get_kallsym(unsigned int symnum, unsigned long *value, char *type,
- 		    char *sym);
+ int bpf_get_kallsym(struct bpf_kallsym_cursor *cursor, loff_t pos,
+ 		    bool first, unsigned long *value, char *type, char *sym);
 +int bpf_kallsyms_query_name(unsigned int *symnum,
 +			    const struct kallsyms_name_query *q,
 +			    unsigned long *value, char *sym);
  struct bpf_prog *bpf_prog_ksym_find(unsigned long addr);
 =20
  void bpf_prog_kallsyms_add(struct bpf_prog *fp);

--gX+blBuc72f5BuJk
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspNjMACgkQJNaLcl1U
h9Bq3Qf8DQnk7JtFBhGo4WW5A4lT7kdkig5HLrIX+1gYw0Xs5qXp/j1WVW0ddP9G
xAlpdA7nP4BcQWJ257w3azuqkTfXfrhwsjkIbpyC1PW1HgMpKyZBZcdRE4e2h167
rgpPiOomI9rn3GfHFRAI0BVHeTm++RWejRvQ5EP8yTj/4JF9/JDYUAP3jIjiw6Ng
dENne0YSGPjTDzi/pkYMtTwQJwS34auTGGVj9DoOvpAgzIRNgoWF/uK57GPtEFaZ
5p3hBYNlrdnFtF/xemsDdrpmzeqNKcnlbHk1y2D2NUZZLiBb/pNaKBniES5wKDfz
pbDqIGyZna3mp7zkxencuOlPRolLeg==
=7Kya
-----END PGP SIGNATURE-----

--gX+blBuc72f5BuJk--
