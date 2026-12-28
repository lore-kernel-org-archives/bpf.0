Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499524;
	b=Lfgx3e13dMCVQGyb5jAIRUAzXyXhpP/E3xScRFwCjKZ0IoWT4MDm4AyOwZ3OFeiFyS+j
	 VSf31g2476b9NElUoqYkA/g9ZlKV11p6uN3CKw+MsRYqk4bCpYYOEHnzXd/uY1TuPsSFw
	 NkxiTRZVWks/sl43Fc1ARUpjXy7xFhuiOvureIzbuBHEQ6a8AZXQTXy28KmImz/cXpqhS
	 CfDipbHLtx90Ey4T0Ky2ic4csj8JM/xHzAIDx4BMRPdCgyVE4HJqXa86i1BCT8uVg628w
	 NcBUTM1j7utmSMTlxc94B6GOEw97gSSL95Kc9UI5swnTQi+gjc8Smbmomg9uxidiMaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
	b=4kcuBs/beQdAM6md75mxf9NixX5vR4ynlzsWbRDYMk9aSrVU1ieGDvr+JTtBNjdJUM07
	 TookyKO63o12KHVc0ggSE4Jw1gW0i03I/BTHTMwQy21J50sY5bYHvIShvJw3sqJ+d4nOn
	 EIjRt4OexRa6mBW4Bdu17jCBoJFR+hw5YTQe6twu4Cztvb95uGIDc7a66WlMQETF2d/EK
	 pC/mzDTI5Vof4lCfD6VoiiKbw0B75mtVvMVDjNGqY9MoI1Dh+eUhfv+mD8oONCMB2qAA8
	 m6kJ/9pqFxYIMTcE5S9cPVEf1Zs1ZZILe03nVp90vu152M4q71ZLyGJ7CaI5WN/X1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m66lhxO2;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148A0606A31F
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 23:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148A0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m66lhxO2
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c559930c761so724122966b.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 15:12:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499522; x=1799104322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
        b=m66lhxO2A0XqVdSB39wkVdGx53VXzO3ka81TF0HM6rS8wRDSJFKnRvL7Qs+TOKa83K
         xT12ARt6QHQnvZRRyYdbMJ3r4vp78pHBCNhdtosOlygxLUS2zsRqGwe0pvMc75Rmd28J
         p2Ldhx2x/L47Pcfo3WuvbwAPyjWcJVk0pCFqcQZACwejZQFekm0TeoVA/zw0huouIEHX
         kerlqqHpqCgvcGWWutVnoUYndYovTeT0Eg+y4IOAB5QjznVKbTRsIDoD3v/4R8ayDnQ+
         dK0tE3tlaCIG6JW5SP04e51P7sb+jN31XOrh7SZslJZhYLMilnbzkA/2dUo16HBfDF1y
         dP9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499522; x=1799104322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oCmS0CzFtL6FM5wf9Vp0nkq+KaD9NJAEIOIBgD4PzA=;
        b=qF0dk4Fe5OWdiXjpfL9r37fbIBIAi4UmU2q2MvvilbD8WykNIK+T6s7HBEkkGgY3qQ
         RqW+CzmrOFdVJ9OF4K3cTHynq/xx8sh+kP3Z1GnoryChFPel4D5eyDhfUPW5xHpYUnxK
         JH6OmeLjO3BcSTJ0YsjvN+QLbelFuMiUJZ6odCv7ADCAyZg5WdT+Yu9aLSqpPe1CJX4N
         60m5eUnpXhCr+LsRdqhDTTXaauFX0yL4ewQbMZU8BZaQNdqPOPOwvLP2NJ4oOqaqqn4K
         aNdAFDh67jpkT0fVEiUfVEbAu0yMaEBh3wZrWLe7xO4NexvuTJA8e4iewjihtRwzGPXX
         cGAw==
X-Gm-Message-State: AB4q+uGz3uewK/PoL8VehT5A40T9/myPRB3p+qUgO3JdeD2PN5DmZX0+
	il8y1mVjstAKlStl8ff3ZXLJOEVRjaEBcDxfdNqirIHCQKpnoLZ7RhbixC6OgCqFgL0=
X-Gm-Gg: AZFdTZcl9jAz9HR1umKUZHsouaOlvNIJg7UkQ0kp0jcJORLS917fraRbqCUWM1xJBT+
	vdg+cTBIJ//Yxfmam2BXochDnRzuroH9uhzxqsWm6SbRGaaIqinYYo+IWNPzZei3R5EiCmH5b/x
	xrBcSOZXxuNV6WWZDvBV+2y/F7aHKxnV7+nm255GBpbbk2ygeLSc+HJrMHmWI6RmP9RDBXbRBzi
	IjKEhsQYilp3mqbCMcoqCmESNsTJ9sMyZ+/RgjSPQwXyodOWXqqqZ9ip3wzInInUEqKyVmBpMeB
	40TEsT4/EdOCWdX742oZjJA9OM+1/gHfcrYEuX+I4WWJH8v2n2iyxMcKfRXQFWBvfKLc9KiBphd
	S5UOu15AY+FoMAurHgeZvYY6AxVVbrEtOUuefbP1DIrODDZIJzCfqplbZxDWT3FUyjEPB4RhlMM
	n0amwBF9o7dKo9ZcYXro3CR7jJRZxey6a87dIQkzlUlD513Nb4Qm1XNFGBVjo0ByZh/EsTt4DKx
	+ziptJL5JHNg3wMG7+J9+w634Y8zO6y62Ff+1oeb9mW4TJdTukvny7XwmZBx7tRLwzZ9delfpX9
	yWj2mvHDog2c2cR9qA3cWZRusZloMfCsolW1qQugU5ZTuYVm2XWOHRR+Simv9yQQ5yTFp04T8JZ
	4aTDQ4INmkQazTLRuceGwniD00tBJM0GutAtj1ICLeEX7xv6I0b+RsGohY5If0jpHbEoX3+SPKD
	SLJWNRAQNupsW3HitF6AWAwyIau93qA1pdGU3CQHQdIyflNCTwPGj/DUTAGAJlCg==
X-Received: by 2002:a17:907:3e1e:b0:c59:90be:18a4 with SMTP id a640c23a62f3a-c59ea5fbdf1mr1130202066b.7.1798499522328;
        Mon, 28 Dec 2026 15:12:02 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.11.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:01 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>
Subject: [PATCH bpf v2 0/2] bpf, powerpc: Fix two PPC32 JIT miscompilations
Date: Tue, 29 Dec 2026 02:11:48 +0300
Message-Id: <20261228231150.734223-1-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228221547.711994-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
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

This series fixes two cases where the powerpc32 BPF JIT computes a
different result than the interpreter.

Patch 1 removes the merging of a register MOV with the ALU instruction
that follows it. The merge misses several conditions, one of them being
that the ALU instruction can be a jump target. The register then holds a
different value than the one the verifier tracks, so this is the more
serious of the two.

Patch 2 masks the count of 32-bit shifts by register as RFC 9669
requires. It is the powerpc32 counterpart of the powerpc64 fix:

  https://lore.kernel.org/bpf/20261228182723.664809-1-utkuerol71@gmail.com/

The patches are independent of each other and of the powerpc64 fix.

Both problems were found and fixed with the assistance of an AI coding
tool (Claude Code). The patches were tested under QEMU only, not on
powerpc32 hardware. Reproducers are available to maintainers on request.

Changes in v2:
 - Patch 1: drop the changelog sentence claiming the merge could be
   re-added with the three listed conditions. As the automated CI review
   noted, those conditions are necessary but not sufficient: some
   emission sequences (ALU64 BPF_MUL by a power of two, 16-bit BPF_END)
   read dst_reg directly, so the merge was wrong for them even when all
   three held. No code change; the patch removes the merge entirely.
 - Patch 2: unchanged. It is kept in the series only because it applies
   on top of patch 1; there is nothing new to review in its diff.

v1: https://lore.kernel.org/bpf/20261228221547.711994-1-utkuerol71@gmail.com/

Utku Erol (2):
  bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
  bpf, powerpc: Mask the count of 32-bit shifts by register on PPC32

 arch/powerpc/net/bpf_jit_comp32.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

-- 
2.34.1

