Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798625392;
	b=QWuyHUFq8BOANiIZ1cNxbxgMCsL591rGu/qRgai6Jt44gElpuCLnu3+SUe0jvYPoIS9z
	 0OgbTk+RXPGWH5MFXcYEIHe8Svhwg0nVQQySZtlUTBKh7SIx0m4y8S/15JEIapx6Tf/q1
	 McVKdOd8+Hsly6xPi6mKxH90w+bgdZ+IGw260tZF05vxlzrjMgh7zNy303JFkFZCJuKwN
	 tv/2UrTm+gQbRup+SUphJu8RKTu+S3ZGFqGoCDZuRgJZTQGf9zI3zd/0CxayZa4iJH9gS
	 ldnlC2Vkbk4K0ExWQP15GnAVvcfpfpzZFcLOHIVVbP73l/TciKlIm/7wZ3BMOBtNgig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798625392;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Message-Id:References:In-Reply-To:To:Cc:
	 X-Developer-Signature:X-Developer-Key:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Type:
	 Content-Transfer-Encoding;
	bh=1/0I3IK3VCJOhcuZ6MYdVMD9qY7wOras/Y84BKjb8xE=;
	b=1ZGeAjtk8NX80n5M4rlzYspYlWWolfxf+5S/41aq9JIx3eJa5E2Z0vHgvFanN3f4orJd
	 viFMFXLgdMNc5HBKHBUhTe0KC0/Q2Nal6i9SgRlN4Mggnq5Zlqm5ykO+rMAQOVywu6mCD
	 KvkaXYX5QEJjV5SVw09NflYAgFjwWL47yrLkjSXnYfuDEN7WmQi130BA3htsKTnfXz8wK
	 3HdVIVgHA+l0w8O2pce8LOUEC0UZTDvyx/VhGHakAj49lndszG7VxvNuG/Y8o2Gc18FAQ
	 2vYrYhsgrwde6mNdniaTu3EZ3E7JqWQv5CSB40toFkYqFojwPhCaVRcNxqwU2JRP0Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HHKzjr7i;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 632BB606A31F
	for <vhost-user@lists.linux.dev>; Wed, 30 Dec 2026 10:09:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 632BB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=HHKzjr7i
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798625390;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=1/0I3IK3VCJOhcuZ6MYdVMD9qY7wOras/Y84BKjb8xE=;
	b=HHKzjr7iIZb1VcJ8XnC4ewjFAtN2OAjcUwl4zWoAHpjthXdiidcaPhQLPFmR902026vwf3
	vJklmUWaBzmximDl/GrS69x6fzoLETBb25Xjyxrs1GqWYZqn1zTUK8wT32ME4wQgcdSJpk
	cN/HWhWaD/wpqzvW27oKFrTPn5u5V5U=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-694-rhd8NNWmMLOJSvJ_Y3ihhg-1; Wed,
 30 Dec 2026 10:09:46 +0000
X-MC-Unique: rhd8NNWmMLOJSvJ_Y3ihhg-1
X-Mimecast-MFC-AGG-ID: rhd8NNWmMLOJSvJ_Y3ihhg_1798625385
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id F0D6D195604A;
	Wed, 30 Dec 2026 10:09:44 +0000 (UTC)
Received: from localhost (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 330C43001D9B;
	Wed, 30 Dec 2026 10:09:43 +0000 (UTC)
From: =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>
Date: Wed, 30 Dec 2026 14:08:55 +0400
Subject: [PATCH v9 12/25] docs/interop/vhost-user-gpu: document socket
 lifetime
X-Mailing-List: vhost-user@lists.linux.dev
List-Id: <vhost-user.lists.linux.dev>
List-Post: <mailto:vhost-user@lists.linux.dev>
List-Help: <mailto:vhost-user+help@lists.linux.dev>
List-Subscribe: <mailto:vhost-user+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:vhost-user+unsubscribe@lists.linux.dev>
List-Owner: <mailto:vhost-user+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Message-Id: <20261230-issue-4848-v9-12-9f9056a52521@redhat.com>
References: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
In-Reply-To: <20261230-issue-4848-v9-0-9f9056a52521@redhat.com>
To: qemu-devel@nongnu.org
Cc: Akihiko Odaki <odaki@rsg.ci.i.u-tokyo.ac.jp>, 
 Dmitry R <rdmitry@taktcycles.com>, 
 =?utf-8?q?Marc-Andr=C3=A9_Lureau?= <marcandre.lureau@redhat.com>, 
 "Michael S. Tsirkin" <mst@redhat.com>, 
 Stefano Garzarella <sgarzare@redhat.com>, 
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, 
 vhost-user@lists.linux.dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1617;
 i=marcandre.lureau@redhat.com; h=from:subject:message-id;
 bh=NE11zYjgWSAMZN8NCLYkI5xImdL/mqqmgrNEx5dKe/U=;
 b=owEBbQKS/ZANAwAKAdro4Ql1lpzlAcsmYgBrNNg7lTMuIAs1BxaCQp0mJ5h4LzXERIN/9XeGq
 a2JPF/JrjeJAjMEAAEKAB0WIQSHqb2TP4fGBtJ29i3a6OEJdZac5QUCazTYOwAKCRDa6OEJdZac
 5XZQD/9fdooYR4ThRec4r0sZEx2OKA+GAhJ1CgeP4d0PEiEWYXCaSusZ13a4fIdionj3nkPbx1G
 /MzYz3cuKGmooHG4TjiIUZPNHJ3OgipUdthivETq/05k4QaH/1DQlQzeLu7tinmp0r+McFhQx/G
 J5PaeurLACSkqGzjfSwzckI3AdCT7qag15W+CVn0ItO3ZHg4QkTbZqQwqvQG4GVgLe4otdZAH3k
 fkT+KmvHrTsQ5pvSzoH5vc3xdbwqm4LxFtgeEqvBQxNyCuya4x7mHxACxfvdagFibwluqEZl7QM
 9FXtekEZWHGMmwsebHsnyY//yz4UeL0zNl68IiyX4UqmXunCM101U+6h1fs/SPQUk0IhKXqXbse
 ctXtHGRHYmKKUnH2j+XdDOM104MYwWFEY9QaCOZlJYCUk9HuA9idznOKp01y5XVbiKTSkwY3Aco
 ohR63u2T1B4MeXZXdYKu/6Zsk7eVFTv128Du5Dj+mi4QYfTgFNmsaRuNpuFquK0X1qQlovycmyW
 /rXCsJjR97vYMGiIPua+p9axeQ5q+yyWWq5T6Xr0slxN+WncU30jba0lR2mgdCYq/aXEj3Oq34S
 M9KkHm8lfKgz9YV4qrIiJGF9OPaOVyImMkT4KZhdjq6g8ckN2cpJPX/jMxymYfggTGCphHJY8VR
 tLYq/9ANmydaWxA==
X-Developer-Key: i=marcandre.lureau@redhat.com; a=openpgp;
 fpr=87A9BD933F87C606D276F62DDAE8E10975969CE5
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: E4t6CvSuMWqzGPaGsB4evMuL1gNVooizQ8kjkhKuKWc_1798625385
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

The protocol does not say whether VHOST_USER_GPU_SET_SOCKET may be sent
more than once, nor what happens to outstanding replies when the device
stops. QEMU sends a new socket on each device start, and a front-end
may also keep the socket across a restart, so the back-end has to
replace the socket and discard stale replies.

Document both cases.

Signed-off-by: Marc-André Lureau <marcandre.lureau@redhat.com>
---
 docs/interop/vhost-user-gpu.rst | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/docs/interop/vhost-user-gpu.rst b/docs/interop/vhost-user-gpu.rst
index 6e65a1b78741..19836499044a 100644
--- a/docs/interop/vhost-user-gpu.rst
+++ b/docs/interop/vhost-user-gpu.rst
@@ -187,6 +187,23 @@ New messages and communication changes are negotiated thanks to the
 Communication
 =============
 
+Socket lifetime
+---------------
+
+The front-end may send ``VHOST_USER_GPU_SET_SOCKET`` more than once,
+for example on each device start. The back-end must then stop using the
+previous socket, including any reply it was waiting for.
+
+A new socket resets the protocol state: no protocol feature is
+enabled. The back-end must negotiate the protocol features again on
+the new socket.
+
+When the device is stopped, the front-end may close its end of the
+socket or keep it for the next start. If it keeps it, replies to
+requests sent before the stop may still arrive after it. The back-end
+must consume and discard them, so they are not taken for the replies to
+later requests.
+
 Message types
 -------------
 

-- 
2.56.1.663.g77904e546de3

