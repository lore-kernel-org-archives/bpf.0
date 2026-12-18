Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595277;
	b=r3008BNIuMm4Dkq0wGnJxgxi22ADOQ4ZKt1dTcef9/Xk1wgSX/C+HBgdJFy0tFReKwpo
	 J3xIIDU9g9LZrGU/Ix3aB1G0I9IKTJspsKW9V1ZMYRbAbJytrxx/Sqe9SacwG9XKwabwi
	 kJ0KTr9/lnuPq+/zBV436KeGwshrK4ZAspDpIguEWC3EbikEib1zyKxmxPWkbOmoeBN1h
	 GjHNKJWbSe5PkPUp6sNrN3MMNz8GwY9946POxotQ2aDIbXiLA4Mb2fuoYsI8es98UIJPP
	 AV+yKXNxUyNvhaA88VqKIXKFqW0edKnnXRb87EHU7kZxlOTuTdFvJLrpvqK9WbS1NRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
	b=RLJ1MdF2DbpnmVj9Zp5pHdEb9xckpVdGkCStsihxYCrlL+TpG/TJh3GnmYf3cVA8VvNW
	 09PuYbg6VPHPU5uUH/4FAlMYHSRbTl3dMW+NQO1Ff+TFyTGJGQMrlPc1Egj7RwrVQ2s0Z
	 3SDjfI+so44ZkOyo2mc0OaTExD2d1tQ8v8tYlSSJqafjeEKDNZpnaJtBfiLQYRKlpEPNt
	 Yi7EiDKolbCWr4J8XBam9udJ8MffHPcPBNDxtkl/hBsNeHdR7JiHsdI+1UMtO1eDS1CqO
	 4/f9w9IU/lSfg15mhT92pPACqNIrVD0juJuDVRMzTxx4e8rW6uaJaiF+TJ/86Q9Y1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=armoriq.io;
	spf=pass smtp.mailfrom=armoriq.io;
	dkim=pass header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31A87606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 12:01:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31A87606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=armoriq.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=armoriq.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=armoriq-io.20260707.gappssmtp.com header.i=@armoriq-io.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ppd8Aeb1
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b589050416so2557763c88.0
        for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 04:01:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=armoriq-io.20260707.gappssmtp.com; s=20260707; t=1797595276; x=1798200076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=ppd8Aeb1PBwQrqSLqm1f8bPlft3bQqutUH5zusJOSDMgjxPl8/YAOzg4J6Ob2Ci0+i
         ueWFON3VMAqrjxyHvS1SHOKJygXVLiYpucPTtAuA2SyEAym2uBgirU4KvlTdCmtXsw9i
         uvqmT3keOLkk1BeY+CbmpxckwUmI9mFxiW3NhMkuE4mborK+pPhQc36SLayOzQ6MmidX
         VPtgNHqOMOlgv3xgIkUkJsIJuhVv9nGZnCUX+AnENvawQgP4tL7Ym78QS7d1xe2lqsWj
         HK+NsFlEjND4YJQYSx4AyHkA7uZH9+yEzXzrhcuRXQtmOuaRjbQ8YMdDQK57xziUtLn1
         QdBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595276; x=1798200076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pVqS5lS0RoTOTBL4CoDpn/qs9ZBbwa0oy02KVDKJZu4=;
        b=sU1Veck3oHfEq/YW6vxzhcd24gP4IldQdepO64v3akHI3AGzXKnuVPz1UIgIEIEaoM
         3rtuNjlfQ3cWvpYJOs285iZ7Hkvg6aQl+X+f+ymPPj/7crmn5tfBGNHNHz2rQ0LgiqQH
         hADJKS7XbXrOhkN2baKp0XYftMo4fPoixhHUVxxdCss4uBDd8dlPdJhQkPFgjRXz5zy2
         PY7oEQ4iNmLFBPQoEBRbdSyFQfxsdQYAQLUIlNYtDLCY7Y0dNQ7PGUyTg2yU0s8DdK/r
         WGGqAQ5DBevDccASH6wbNom8z2gKvwmGBzTFl+6Gqll3HPYBreQ+JZf77IHdVA6hr5Ks
         9IwA==
X-Gm-Message-State: AB4q+uEV0l9XVS9qmTQQ+t88wiE6+MLp2IDrIvjpZkXCFROentdZ4Y2k
	IqO7Q75fYzIxEZdwVZ6A80wNl3/0qo6FI9dSGMuxm0AXxhIjQ35VfCvxA7bkTjvr7Utvct6RkSj
	gb7jz/odj
X-Gm-Gg: AZFdTZdBSStKCW27ucYUNdcUFz+eHIFt/6+YXtyDPWKYYoohyPNUFwQGOD5DtA4IGVl
	07kKuqtpr7Z7hSiOoageZZGZWnEbe7XPe0a42dinKzj/8nKT3ErP2DpGtuhPMAE2vL4ITtlUGpc
	9Ws4OKYPv7stY//yhlptH/Ffjd8Nv2mW2/N7bhZbSb2bIIBGC4q2PHvpvCRvgr2UfTjXZ77RAx/
	KTwox9e5/TXnOq6NHM0emBs9dHamDhx3rq1ixPrgHIhfrk6o6RR/3vr2dvyY0gCPH/I0lCI0yvv
	Jg+fSeKe0nx+baRLjtNUt+0uZgGZo9DDdvyxuAVGlbDMCpMx7cr8eWd7fk52qNiy9h9oPv25Gs7
	pOIFABRQ/FTn0z7zkxYx2nzLtjijTiGcLUOmou5no28GBhMKm4S1zN3gcFYmdMN6/HNPtjSavfp
	GVUObd+seOadWUgRp5vkBeWSH4ftaQoQEGF0MxDYkmnZk52Z44UBxIlx8cQiN+L9vbG2p1tIJIb
	ilaMBmk0JJOvcA5BqmyNTPUh1P3gjLhJuO5Z157P9Zb3Eg5Kx+WC3V/FmfRtfnZus/yleGnhPR3
	mF36xyVpD+f28zMRoh40aQcBy5IR5dSCw57O7u/T1BqI2VLL9dBnAOETOB9JKQ6aBK01WX209Oy
	+SpKMEUM51wjNz7EytCeVmbe6yhnyPqtsmsfNbsJUFnpCJozZZK8VnFDt48Vtc0mxTV9ea58B7+
	SYezxjgeGWy5ZrxkvLcAS2Iq6/JDoFzk0rX1IVByk52pcb5IFei15YvHxUk9HEJMa+kMBmIm+bU
	0VxhA==
X-Received: by 2002:a05:693c:2d8f:b0:386:3e56:d039 with SMTP id 5a478bee46e88-38a725a1433mr6997306eec.9.1797595276177;
        Fri, 18 Dec 2026 04:01:16 -0800 (PST)
Received: from localhost.localdomain ([2409:40f4:404a:aad2:c1ea:adf2:e4c7:32ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a619ea61esm26496707eec.2.2026.12.18.04.01.04
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 18 Dec 2026 04:01:15 -0800 (PST)
From: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>
To: bpf@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-security-module@vger.kernel.org
Cc: "HARIHARA SUDHAN. R" <harisudhan@armoriq.io>,
	"Liam R. Howlett" <liam@infradead.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Ben Segall <bsegall@google.com>,
	David Hildenbrand <david@kernel.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Ingo Molnar <mingo@redhat.com>,
	James Morris <jmorris@namei.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Juri Lelli <juri.lelli@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	Kees Cook <kees@kernel.org>,
	Ketan Bhardwaj <ketan@armoriq.io>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Mel Gorman <mgorman@suse.de>,
	Michal Hocko <mhocko@suse.com>,
	Mike Rapoport <rppt@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Valentin Schneider <vschneid@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Vlastimil Babka <vbabka@kernel.org>
Subject: [RFC PATCH v5 6/6] MAINTAINERS: add an entry for the Kernel Assurance Plane
Date: Fri, 18 Dec 2026 17:29:47 +0530
Message-ID: <20261218115947.11385-7-harisudhan@armoriq.io>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218115947.11385-1-harisudhan@armoriq.io>
References: <20261218115947.11385-1-harisudhan@armoriq.io>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the KAP maintainers and the files they look after.

Assisted-by: Claude
Co-developed-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: Ketan Bhardwaj <ketan@armoriq.io>
Signed-off-by: HARIHARA SUDHAN. R <harisudhan@armoriq.io>
---
 MAINTAINERS | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index f53047aa8..0946d151e 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -14118,6 +14118,16 @@ W:	https://linuxtv.org
 T:	git git://linuxtv.org/media.git
 F:	drivers/media/radio/radio-keene*
 
+KERNEL ASSURANCE PLANE (KAP)
+M:	Ketan Bhardwaj <ketan@armoriq.io>
+M:	HARIHARA SUDHAN. R <harisudhan@armoriq.io>
+L:	linux-security-module@vger.kernel.org
+S:	Supported
+F:	Documentation/ABI/testing/securityfs-kap
+F:	Documentation/security/kap.rst
+F:	include/linux/kap.h
+F:	security/kap/
+
 KERNEL AUTOMOUNTER
 M:	Ian Kent <raven@themaw.net>
 L:	autofs@vger.kernel.org
-- 
2.43.0

